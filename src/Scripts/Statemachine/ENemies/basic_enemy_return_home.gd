class_name BasicEnemyReturnHome extends State

@export var idle_state : State

func enter() -> void:
	parent.animation_player.play(animation_name)

func exit() -> void:
	parent.velocity.x = 0
	parent.velocity.z = 0

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	
	var direction : Vector3 = (parent.home_position - parent.global_position).normalized()
	var target_angle = atan2(direction.x, direction.z)
	parent.rotation.y = target_angle
	
	var move_direction : Vector3 = parent.global_basis.z
	parent.velocity.x = move_direction.x * parent.move_speed * _delta
	parent.velocity.z = move_direction.z * parent.move_speed * _delta
	
	parent.move_and_slide()	
	
	if parent.global_position.distance_to(parent.home_position) <= 0.5:
		return idle_state

	return null
