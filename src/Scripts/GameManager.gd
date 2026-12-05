extends Node


var player_ids : Array[int] = [1]

var player_max_health : int = 100
var player_health : int = player_max_health

signal player_health_changed
signal enemy_locked_on(enemy_name : String, current_health : int, max_health : int)
signal enemy_hurt(enemy : TestEnemy)
signal enemy_died(enemy : TestEnemy)
signal lock_on_released
