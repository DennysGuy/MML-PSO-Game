class_name PlayerSprint extends State

@export var idle_state : State
@export var dash_state : State
@export var sword_swing_2 : State
@export var shoot_state : State
@export var run_state : State

var deceleration : float = 10.0

func enter() -> void:
	parent.play_animation(&"Run")
	parent.animation_player.speed_scale = 1.5
	
func exit() -> void:
	parent.animation_player.speed_scale = 1.0

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null


func process_physics(_delta: float) -> State:
	if Input.is_action_just_pressed("main_weapon_attack"):
		if parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.ENERGY_SWORD_SHIELD or parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.LONG_SWORD:
			return sword_swing_2
		elif parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.PLASMA_PISTOL and GameManager.current_energy >= parent.equipment_component.equipped_weapon.weapon_data.energy_consumption:
			return shoot_state
	
	if Input.is_action_just_pressed("sprint"):
		return run_state
	
	var raw_input := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backwards"
	)

	# Camera-relative movement
	var forward = parent.camera.global_basis.z
	var right = parent.camera.global_basis.x

	var move_direction = forward * raw_input.y + right * raw_input.x
	move_direction.y = 0.0
	move_direction = move_direction.normalized()

	# Direct horizontal velocity control
	parent.velocity.x = move_direction.x * parent.move_speed * _delta * 2
	parent.velocity.z = move_direction.z * parent.move_speed * _delta * 2

	parent.move_and_slide()

	# Remember last movement direction
	if raw_input != Vector2.ZERO:
		parent.last_movement_direction = move_direction

	# Smoothly rotate character toward movement direction
	var target_angle := Vector3.BACK.signed_angle_to(
		parent.last_movement_direction,
		Vector3.UP
	)

	parent.model.global_rotation.y = lerp_angle(
		parent.model.rotation.y,
		target_angle,
		parent.rotation_speed * _delta
	)

	# Transition to idle
	if raw_input == Vector2.ZERO:
		return idle_state

	return null
