extends State


func enter() -> void:
	parent.is_dead = true
	parent.can_hurt = false
	parent.play_animation(&"death")

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:

	return null
