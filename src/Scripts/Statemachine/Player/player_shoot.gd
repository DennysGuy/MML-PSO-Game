class_name PlayerShoot extends State

func enter() -> void:
	parent.play_animation(&"ShootStationary")

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	return null
