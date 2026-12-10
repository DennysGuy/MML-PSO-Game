class_name BasicPistol extends Node3D

@onready var bullet_spawn_position: Marker3D = $BulletSpawnPosition

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.gun_fired.connect(spawn_bullet)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawn_bullet(player : Player, direction : Vector3, parent : Node, rotation : Vector3) -> void:
	var bullet : PlasmaBullet = preload("uid://b0e5xduv4d4ak").instantiate()
	bullet.global_position = bullet_spawn_position.global_position
	bullet.direction = direction
	bullet.rotation = rotation
	bullet.player = player
	parent.add_child(bullet)
