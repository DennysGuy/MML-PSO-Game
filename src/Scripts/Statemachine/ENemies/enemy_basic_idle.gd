class_name EnemyBasicIdleState extends State


@export var roar_state : State

func enter() -> void:
	parent.play_animation(&"idle werewolf")

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.check_if_player_detected():
		return roar_state
	
	parent.move_and_slide()
	return null
