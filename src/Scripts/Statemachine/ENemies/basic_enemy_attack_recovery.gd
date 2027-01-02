class_name BasicEnemyAttackRecovery extends State

@export var attack_state : State
@export var patrol_state : State
@export var recovery_time : float = 1.0
func enter() -> void:
	parent.play_animation(&"idle werewolf")
	parent.timer.wait_time = recovery_time
	parent.timer.start()

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.player and parent.timer.time_left <= 0:
		if parent.player.is_dead: 
			parent.player = null
			return patrol_state

		return attack_state
	
	return null
