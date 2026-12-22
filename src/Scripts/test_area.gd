class_name TestArea extends Node3D

@onready var projectile_multiplayer_spawner: MultiplayerSpawner = $ProjectileMultiplayerSpawner
const PLASMA_BULLET = preload("uid://b0e5xduv4d4ak")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !GameManager.player_ids.is_empty():
		
		if !multiplayer.is_server():
			return
		
		for id in GameManager.player_ids:
			create_player(id)
	GameManager.bullet_spawned.connect(spawn_bullet)
	projectile_multiplayer_spawner.spawn_function = spawn_projectile

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func create_player(id:int) -> void:
	var player : Player = preload("uid://8jr05jbtgoba").instantiate()
	player.name = str(id)
	player.set_multiplayer_authority(id)
	%Players.add_child(player)

func spawn_bullet(player : Player, pos : Vector3, direction : Vector3, rot : Vector3) -> void:
	if !multiplayer.is_server():
		return
	
	projectile_multiplayer_spawner.spawn({
		"position": pos, 
		"direction": direction,
		"rotation": rot,
		"player": player
	})


func spawn_projectile(data: Dictionary) -> Node:
	var bullet: PlasmaBullet = PLASMA_BULLET.instantiate()

	bullet.global_position = data["position"]
	bullet.direction = data["direction"]
	bullet.rotation = data["rotation"]
	bullet.player = data["player"]

	return bullet
