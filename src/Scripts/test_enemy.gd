class_name TestEnemy extends Entity

@onready var timer: Timer = $Timer
@onready var roar: BasicEnemyRoar = $Statemachine/Roar
var home_position : Vector3 = Vector3.ZERO
var player : Player
@onready var person: MeshInstance3D = $"RAVENHIDE/Armature_001/Skeleton3D/hombree lobo"

@onready var player_detector: Area3D = $PlayerDetector

@onready var lock_on_pointer: LockOnPointer = $LockOnPointer

const MIN_DISTANCE_TO_PLAYER : int = 1.5
@onready var hurt_animation_player: AnimationPlayer = $HurtAnimationPlayer

@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

@export var enemy_name : String
@export var max_radius : int
@export var xp : int

@onready var chase_speed : float = move_speed * 2

var last_player_id : int

func _ready() -> void:
	super()
	self.set_multiplayer_authority(1)
	health_component.damage_applied.connect(play_hurt_squish)
	home_position = global_position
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

func check_if_player_in_range() -> bool:
	if is_instance_valid(player) and self.global_position.distance_to(player.global_position) <= MIN_DISTANCE_TO_PLAYER:
		return true
	
	return false

#func check_if_player_detected() -> bool:
	#if player_detector.is_colliding():
		#var body :=  player_detector.get_collider()
		#if body is Player:
			#return true
	#
	#return false


func play_hit_flash() -> void:

	# Get the base material (shared)
	var base_mat: Material = person.get_active_material(0)

	# Get the next-pass flash material
	var flash_mat: ShaderMaterial = base_mat.next_pass

	# Enable flash
	flash_mat.set("shader_parameter/flash", 0.7)
	await get_tree().create_timer(0.05).timeout
	flash_mat.set("shader_parameter/flash", 0.0)

func _on_player_detector_body_entered(body: Node3D) -> void:
	if body is Player and !aggrod:
		player = body
		state_machine.change_state(roar)

func play_hurt_squish(current_health : int, damage : int) -> void:
	hurt_squish.rpc()

@rpc("any_peer","call_local","reliable")
func hurt_squish() -> void:
	hurt_animation_player.play("HurtSquish")
