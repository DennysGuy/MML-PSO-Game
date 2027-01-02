class_name BasicEnemyAttack extends State

@export var chase_state : State
@export var patrol_state : State
@export var attack_recovery_state : State

func enter() -> void:
	parent.play_animation(&"front attack werewolf_001")
	parent.timer.wait_time = 0.75
	parent.timer.start()
	parent.attack_component.start_attack()
	
func exit() -> void:
	parent.attack_component.finish_attack()

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	
	if parent.timer.time_left <= 0:
		if parent.player and parent.player.is_dead:
			parent.player = null
			parent.aggrod = false
			return patrol_state
		
		if !parent.check_if_player_in_range():
			return chase_state
		else:
			return attack_recovery_state
	
	return null
