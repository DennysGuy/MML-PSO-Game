class_name TestEnemy extends Entity

@onready var timer: Timer = $Timer
var player : Player

const MIN_DISTANCE_TO_PLAYER : int = 1.0

func _ready() -> void:
	super()
	state_machine.init(self)

func _process(delta: float) -> void:
	if !player:
		player = get_tree().get_first_node_in_group("Player")
	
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

func check_if_player_in_range() -> bool:
	if self.global_position.distance_to(player.global_position) <= MIN_DISTANCE_TO_PLAYER:
		return true
	
	return false
