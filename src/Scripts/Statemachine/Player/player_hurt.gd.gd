class_name PlayerHurt extends State

@export var idle_state : State

func enter() -> void:
	parent.play_animation(&"Hurt")
	parent.state_timer.wait_time = 0.5
	parent.camera.start_shake(0.8)
	parent.state_timer.start()
	parent.can_hurt = false
	
func exit() -> void:
	parent.can_hurt = true

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.state_timer.time_left <= 0:
		return idle_state

	return null
