class_name TestEnemy extends Entity

@onready var timer: Timer = $Timer

func _ready() -> void:
	state_machine.init(self)

func _process(delta: float) -> void:
	state_machine.process_frame(delta)

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)
	var y_velocity = velocity.y
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y = y_velocity + gravity * delta

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)


func _on_hurt_box_area_entered(area: Area3D) -> void:
	if area is HurtBox:
		damage(10)
