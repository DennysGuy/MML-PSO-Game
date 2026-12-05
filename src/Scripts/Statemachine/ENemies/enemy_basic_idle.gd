class_name EnemyBasicIdleState extends State


@export var roar_state : State
@export var patrol_state : State

func enter() -> void:
	parent.play_animation(&"idle werewolf")
	
	parent.timer.wait_time = randf_range(3.0,6.0)
	parent.timer.start()
	
func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	
	if parent.check_if_player_detected():
		return roar_state
	
	if parent.timer.time_left <= 0:
		return patrol_state
	
	parent.move_and_slide()
	return null
