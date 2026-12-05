class_name TestEnemy extends Entity

@onready var timer: Timer = $Timer
@onready var player_detector: RayCast3D = $PlayerDetector
var home_position : Vector3 = Vector3.ZERO
var player : Player

const MIN_DISTANCE_TO_PLAYER : int = 1.5

@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

@export var enemy_name : String
@export var max_radius : int

@onready var chase_speed : float = move_speed * 2

func _ready() -> void:
	super()
	home_position = global_position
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

func check_if_player_detected() -> bool:
	if player_detector.is_colliding():
		var body :=  player_detector.get_collider()
		if body is Player:
			return true
	
	return false
