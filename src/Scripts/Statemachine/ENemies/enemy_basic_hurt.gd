class_name EnemyBasicHurt extends State

@export var idle_state : State
@export var chase_state : State
@export var attack_recovery_state : State
func enter() -> void:
	parent.play_animation(&"hit reaction werewolf_001")
	#parent.can_hurt = false
	parent.timer.wait_time = 0.75
	parent.timer.start()
func exit() -> void:
	#parent.can_hurt = true
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.timer.time_left <=0:
		if parent.check_if_player_in_range():
			parent.play_animation(&"idle werewolf")
			return attack_recovery_state
		parent.play_animation(&"idle werewolf")
		return chase_state
	return null
