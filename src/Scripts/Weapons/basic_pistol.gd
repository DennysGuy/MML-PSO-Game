class_name BasicPistol extends Node3D

@onready var bullet_spawn_position: Marker3D = $BulletSpawnPosition

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.gun_fired.connect(bullet_spawn)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#@rpc("authority", "call_local", "reliable")
#func spawn_bullet(player : Player, direction : Vector3, parent : Node, rot: Vector3) -> void:
#	var bullet : PlasmaBullet = preload("uid://b0e5xduv4d4ak").instantiate()
#	bullet.global_position = bullet_spawn_position.global_position
#	bullet.direction = direction
#	bullet.rotation = rot
#	bullet.player = player
#	parent.add_child(bullet)


func bullet_spawn(player : Player, direction : Vector3, rot : Vector3) -> void:
	if !is_multiplayer_authority():
		return
	
	if multiplayer.is_server():
		server_spawn_bullet(player, direction, rot)
	else:
		request_shot.rpc_id(1,player, direction, rot)

func server_spawn_bullet(player : Player, direction : Vector3, rot : Vector3) -> void:
	
	if !multiplayer.is_server():
		return
	
	GameManager.bullet_spawned.emit(player, bullet_spawn_position.global_position, direction, rot)

@rpc("any_peer", "call_remote", "reliable")
func request_shot(player : Player, pos : Vector3, direction : Vector3, rot : Vector3) -> void:
	if !multiplayer.is_server():
		return
	
	if multiplayer.get_remote_sender_id() != get_multiplayer_authority():
		return
	
	server_spawn_bullet(player, direction, rot)
