extends Node


var player_ids : Array[int] = [1]

var player_max_health : int = 100
var player_health : int = player_max_health

var energy_tank : float = 100.0
var current_energy : float = energy_tank

signal player_health_changed
signal enemy_locked_on(enemy_name : String, current_health : int, max_health : int)
signal enemy_hurt(enemy : TestEnemy)
signal enemy_died(enemy : TestEnemy)
signal lock_on_released
signal gun_fired(player : Player, direction : Vector3, rotation : Vector3)
signal energy_depleted
signal bullet_spawned(player : Player, pos : Vector3, direction : Vector3, rot : Vector3)
