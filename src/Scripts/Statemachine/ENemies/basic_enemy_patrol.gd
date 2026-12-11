class_name EnemyBasicPatrol extends State

var direction : Vector3 = Vector3.ZERO

@export var return_home_state : State
@export var idle_state : State
@export var roar_state : State

func enter() -> void:
	parent.play_animation(&"walk werewolf")
	direction = get_random_direction()
	parent.timer.wait_time = randf_range(4.0,7.0)
	parent.timer.start()

func exit() -> void:
	parent.velocity.x = 0
	parent.velocity.z = 0

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	var target_angle = atan2(direction.x, direction.z)
	parent.rotation.y = target_angle
	
	var move_direction : Vector3 = parent.global_basis.z
	parent.velocity.x = move_direction.x * parent.move_speed * _delta
	parent.velocity.z = move_direction.z * parent.move_speed * _delta
	
	parent.move_and_slide()
	
	#if parent.check_if_player_detected():
		#return roar_state
	
	if parent.global_position.distance_to(parent.home_position) > parent.max_radius:
		return return_home_state
	
	if parent.timer.time_left <= 0:
		return idle_state
	
	return null


func get_random_direction() -> Vector3:
	var rand_direction = Vector3(randf_range(-1.0,1.0),0.0,randf_range(-1.0,1.0))
	return rand_direction.normalized()
