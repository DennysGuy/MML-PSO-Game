class_name PlasmaBullet extends Node3D

@export var speed : float = 100
var direction : Vector3 = Vector3.ZERO
var player : Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

	if global_position.distance_to(player.global_position) >= player.equipped_weapon.weapon_data.attack_range:
		queue_free()

func _on_area_3d_area_entered(area: Area3D) -> void:
	var parent = area.get_parent()
	if parent is TestEnemy:
		parent.health_component.receive_damage(4)
		queue_free()
