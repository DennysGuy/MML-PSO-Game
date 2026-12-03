class_name PlayerSwordSwing3 extends State

@export var idle_state : State
@export var sword_swing_1 : State
var dash_direction : Vector3
func enter() -> void:
	parent.attack_component.start_attack()
	buffer_timer = buffer_time
	parent.play_animation(&"Swing3")
	parent.state_timer.wait_time = parent.animation_player.current_animation_length
	parent.state_timer.start()
	parent.rotate_player_to_locked_on_target()
	dash_direction = parent.model.transform.basis.z
func exit() -> void:
	parent.attack_component.finish_attack()
	relevant_button_pressed = false

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	buffer_time -= _delta
	
	if Input.is_action_pressed("move_forward"):
		parent.velocity.x = dash_direction.x * parent.swing_friction
		parent.velocity.z = dash_direction.z * parent.swing_friction
	
	if Input.is_action_just_pressed("main_weapon_attack") and buffer_time > 0:
		relevant_button_pressed = true
	
	if parent.state_timer.time_left <= 0:
		if relevant_button_pressed:
			return sword_swing_1
		
		return idle_state
	
	parent.move_and_slide()
	
	return null
