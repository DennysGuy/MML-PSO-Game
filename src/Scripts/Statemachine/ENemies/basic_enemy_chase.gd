class_name BasicEnemyChase extends State

@export var attack_recovery_state : State
@export var return_home_state : State

func enter() -> void:
	parent.play_animation(&"RUN werewolf_001")

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	
	var direction : Vector3 = (parent.player.global_position - parent.global_position).normalized()
	var target_angle = atan2(direction.x, direction.z)
	parent.rotation.y = target_angle
	
	var move_direction : Vector3 = parent.global_basis.z
	parent.velocity.x = move_direction.x * parent.chase_speed * _delta
	parent.velocity.z = move_direction.z * parent.chase_speed * _delta
	
	parent.move_and_slide()
	
	if parent.check_if_player_in_range():
		return attack_recovery_state
	
	return null
