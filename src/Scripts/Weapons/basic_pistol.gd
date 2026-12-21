class_name BasicPistol extends Node3D

@onready var bullet_spawn_position: Marker3D = $BulletSpawnPosition

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.gun_fired.connect(bullet_spawn)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@rpc("authority", "call_local", "reliable")
func spawn_bullet(player : Player, direction : Vector3, parent : Node, rot: Vector3) -> void:
	var bullet : PlasmaBullet = preload("uid://b0e5xduv4d4ak").instantiate()
	bullet.global_position = bullet_spawn_position.global_position
	bullet.direction = direction
	bullet.rotation = rot
	bullet.player = player
	parent.add_child(bullet)

func bullet_spawn(player : Player, direction : Vector3, parent : Node, rot : Vector3) -> void:
	if !is_multiplayer_authority():
		return
	
	spawn_bullet.rpc(player, direction, parent, rot)
