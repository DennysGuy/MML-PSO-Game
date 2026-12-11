class_name BasicEnemyRoar extends State


@export var attack_state : State
@export var chase_state : State

func enter() -> void:
	parent.aggrod = true
	parent.play_animation(&"roar werewolf")
	parent.timer.wait_time = 2.7
	parent.timer.start()

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.timer.time_left <= 0:
		if parent.check_if_player_in_range():
			return attack_state 
		return chase_state
	
	return null
