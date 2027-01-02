class_name PlayerSwordSwing2 extends State

@export var idle_state : State
@export var sword_swing_3 : State
@export var dash_state : State

var dash_direction : Vector3
func enter() -> void:
	parent.can_swap_weapons = false
	parent.animation_player.speed_scale = 1.0
	parent.camera.start_shake(0.2)
	parent.set_dash_buffer_time()
	parent.attack_component.start_attack()
	buffer_timer = buffer_time
	parent.play_animation(&"SwingCyclone")
	parent.state_timer.wait_time = parent.animation_player.current_animation_length
	parent.state_timer.start()
	parent.equipment_component.weapon_scene.enable_trail()
	if !parent.locked_on_enemy:
		parent.model.rotation.y = atan2(parent.last_movement_direction.x,parent.last_movement_direction.z)
	else:
		parent.rotate_player_to_locked_on_target()
		
	dash_direction = parent.model.transform.basis.z
func exit() -> void:
	parent.equipment_component.weapon_scene.disable_trail()
	buffer_time = 5.0
	parent.animation_player.speed_scale = 1.0
	parent.attack_component.finish_attack()
	relevant_button_pressed = false
	parent.can_swap_weapons = true

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	buffer_time -= 30 * _delta


	parent.set_last_move_direction()

	parent.velocity.x = dash_direction.x * parent.swing_friction
	parent.velocity.z = dash_direction.z * parent.swing_friction
	
	if Input.is_action_just_pressed("main_weapon_attack") and buffer_time <= 0:
		relevant_button_pressed = true

	if Input.is_action_just_pressed("jump") and parent.dash_buffer_timer > 0:
		parent.dash_button_pressed = true
	
	if parent.state_timer.time_left <= 0:
		
		if parent.dash_button_pressed:
			return dash_state
		
		if relevant_button_pressed:
			return sword_swing_3
		
		return idle_state
	
	parent.move_and_slide()
	
	return null
