class_name Player extends Entity

@export_group("Camera")
@export_range(0.0,1.0) var mouse_sensitivity : float = 0.25
@export_range(1.0,2.0) var joy_stick_sensivity : float = 1.5
@onready var camera_pivot : Node3D = %CameraPivot
@onready var camera : Camera3D = %Camera3D
var camera_input_direction : Vector2 = Vector2.ZERO
var last_movement_direction : Vector3 = Vector3.BACK

var locked_on_enemy : TestEnemy = null

@export_group("Player Stats")
@export var dash_speed : float = 120.0
@export var swing_friction : float = 20.0

@export_group("Utilities")
@export var state_timer : Timer

var dash_buffer_time : float = 10.0
var dash_buffer_timer : float = 0.0
var dash_button_pressed : bool = false
var can_swap_weapons : bool = true

@export var right_hand_connection_point: Node3D

var equipped_weapon : WeaponInstance = preload("uid://b0bch76vur7p1")
var sub_weapon : WeaponInstance = preload("uid://n22cx2k4xxgq")

var weapon_scene : Node3D

func _ready() -> void:
	super()
	if equipped_weapon:
		equip_weapon(equipped_weapon)
	GameManager.enemy_hurt.connect(check_if_is_locked_on_enemy)
	GameManager.enemy_died.connect(enemy_died)
	GameManager.enemy_died.connect(choose_lock_on_target)
	camera.current = is_multiplayer_authority()
	animation_player.speed_scale = 1.0
	state_machine.init(self)
	
func _enter_tree() -> void:
	set_multiplayer_authority(int(name))

func _input(event : InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)
	var is_camera_motion := (
		event is InputEventMouseMotion and
		Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)

	if is_camera_motion and !locked_on_enemy:
		camera_input_direction = event.screen_relative * mouse_sensitivity

func _physics_process(delta: float) -> void:
	
	if !is_multiplayer_authority():
		return
		
	state_machine.process_physics(delta)
	
	if dash_buffer_timer > 0:
		dash_buffer_timer -= 15 * delta
	
	if Input.is_action_just_pressed("lock_on"):
		if !locked_on_enemy:
			choose_lock_on_target()
		else:
			locked_on_enemy.lock_on_pointer.hide()
			locked_on_enemy = null
			GameManager.lock_on_released.emit()
			print("This is Enemy Locked on %s" % locked_on_enemy)

	if locked_on_enemy:
		if Input.is_action_just_pressed("lock_on_left") and Input.is_action_just_pressed("lock_on_right"):
			print("Can't press both")
		
		elif Input.is_action_just_pressed("lock_on_left"):
			switch_lock_on_target(-1)
		
		elif Input.is_action_just_pressed("lock_on_right"):
			switch_lock_on_target(1)
		
	if Input.is_action_just_pressed("swap_weapons") and can_swap_weapons:
		swap_weapons.rpc()
	
	camera_pivot.rotation.x += camera_input_direction.y * delta
	camera_pivot.rotation.x = clamp(camera_pivot.rotation.x, -PI/6.0, PI/3.0)
	camera_pivot.rotation.y -= camera_input_direction.x * delta
	
	camera_input_direction = Vector2.ZERO
	
	if locked_on_enemy:
		set_lock_on_camera(delta)

	var ground_speed := velocity.length()
	var y_velocity = velocity.y
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y = y_velocity + gravity * delta
	
	sync_pos.rpc(global_position)
	#if velocity.y > 0:
		#play_animation(&"Jump")
	#else:
		#play_animation(&"Fall")
			
	var raw_camera_input := Input.get_vector("rotate_camera_left","rotate_camera_right","rotate_camera_up","rotate_camera_down")
	camera_input_direction = raw_camera_input * joy_stick_sensivity
	
func set_lock_on_camera(delta: float) -> void:
	if !is_instance_valid(locked_on_enemy):
		locked_on_enemy = null
		return

	var player_location = global_position
	var enemy_location = locked_on_enemy.global_position

	# Direction from player to enemy
	var direction = enemy_location - player_location

	# Calculate horizontal angle
	var target_angle = atan2(direction.x, direction.z)

	# Smoothly rotate camera pivot horizontally
	camera_pivot.rotation.y = lerp_angle(
	camera_pivot.rotation.y,
	target_angle,
	5.0 * delta
	)

func choose_lock_on_target(enemy : TestEnemy = null) -> void:
	
	if get_tree().get_nodes_in_group("Enemies").is_empty():
		return
	
	var closest_target : TestEnemy = null
	for child in get_tree().get_nodes_in_group("Enemies"):
		if camera.is_position_behind(child.global_position):
			continue	
		
		if child == enemy:
			return
		
		if !closest_target:
			closest_target = child
		else:
			var next_target := child as TestEnemy
			if next_target.global_position.distance_to(global_position) < closest_target.global_position.distance_to(global_position):
				closest_target = next_target
				
	locked_on_enemy = closest_target
	if locked_on_enemy and is_instance_valid(locked_on_enemy):
		locked_on_enemy.lock_on_pointer.show()
		GameManager.enemy_locked_on.emit(locked_on_enemy.enemy_name, locked_on_enemy.health_component.current_health, locked_on_enemy.health_component.max_health)
	
func switch_lock_on_target(direction : int) -> void:
	if !is_instance_valid(locked_on_enemy):
		return
	
	locked_on_enemy.lock_on_pointer.hide()
	
	var current_screen_position = camera.unproject_position(locked_on_enemy.global_position)
	
	var best_enemy : TestEnemy = null
	var best_score = INF
	
	var enemies = get_tree().get_nodes_in_group("Enemies")
	
	for enemy in enemies:
		
		if enemy.health_component.current_health <= 0:
			continue
		
		if enemy == locked_on_enemy:
			continue
		
		if !is_instance_valid(enemy):
			continue
		
		if camera.is_position_behind(enemy.global_position):
			continue
		
		var screen_pos = camera.unproject_position(enemy.global_position)
		var horizontal_difference = screen_pos.x - current_screen_position.x
		
		if direction == -1 and horizontal_difference >= 0:
			continue
		
		if direction == 1 and horizontal_difference <= 0:
			continue
		
		var vertical_difference = abs(screen_pos.y - current_screen_position.y)
		var score = abs(horizontal_difference) + vertical_difference * 1.5
		
		if score < best_score:
			best_score = score
			best_enemy = enemy
	
	if best_enemy:
		locked_on_enemy = best_enemy
		locked_on_enemy.lock_on_pointer.show()
		print("Switched target to: ", locked_on_enemy)
		GameManager.enemy_locked_on.emit(locked_on_enemy.enemy_name, locked_on_enemy.health_component.current_health, locked_on_enemy.health_component.max_health)

func rotate_player_to_locked_on_target() -> void:
	if !locked_on_enemy:
		print("No enemy to lock on to!")
		return
	
	var direction = (locked_on_enemy.global_position - global_position).normalized()
	var target_angle = atan2(direction.x, direction.z)
	
	model.rotation.y = target_angle

func enable_hit_box() -> void:
	hit_box.monitoring = true

func disable_hit_box() -> void:
	hit_box.monitoring = false

func set_last_move_direction() -> void:
	var raw_input := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backwards"
	)

	var forward = camera.global_basis.z
	var right = camera.global_basis.x

	var move_direction = forward * raw_input.y + right * raw_input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	if raw_input != Vector2.ZERO:
		last_movement_direction = move_direction
		
@rpc("authority", "call_local", "reliable")
func swap_weapons() -> void:
	var stored_weapon : WeaponInstance = equipped_weapon
	equipped_weapon = sub_weapon
	sub_weapon = stored_weapon
	equip_weapon(equipped_weapon)
	
func set_dash_buffer_time() -> void:
	dash_buffer_timer = dash_buffer_time

func check_if_is_locked_on_enemy(enemy : TestEnemy) -> void:
	if locked_on_enemy and enemy == locked_on_enemy:
		GameManager.enemy_locked_on.emit(locked_on_enemy.enemy_name, locked_on_enemy.health_component.current_health, locked_on_enemy.health_component.max_health)

func enemy_died(enemy : TestEnemy) -> void:
	if locked_on_enemy and locked_on_enemy == enemy:
		GameManager.lock_on_released.emit()


func equip_weapon(weapon_instance : WeaponInstance) -> void:
	attack_component.hit_box = null
	
	var weapon_data : WeaponData = weapon_instance.weapon_data
	var weapon  = weapon_data.weapon_scene.instantiate()
	
	if right_hand_connection_point.get_child(0):
		right_hand_connection_point.get_child(0).queue_free()
	
	right_hand_connection_point.add_child(weapon)
	weapon_scene = weapon
	
	if weapon_data.weapon_type == weapon_data.WEAPON_TYPE.ENERGY_SWORD_SHIELD:
		weapon.hit_box.parent = self
		attack_component.hit_box = weapon_scene.hit_box

@rpc("authority","call_local", "reliable")
func fire_pistol() -> void:
	#GameManager.gun_fired.emit(self, model.global_transform.basis.z, model.rotation)
	var weapon : BasicPistol = weapon_scene
	weapon.bullet_spawn(self, model.global_transform.basis.z,model.rotation)
	
func fire_gun() -> void:
	fire_pistol.rpc()
