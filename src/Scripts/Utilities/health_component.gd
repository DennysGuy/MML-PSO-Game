class_name HealthComponent extends Node

@export var parent : Entity
@export var max_health : int = 100
@export var stats_component : StatsComponent
var current_health : int

signal damage_applied(current_health : int, damage : int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_health = max_health
	
	if parent and parent is Player:
		current_health = stats_component.player_stats["Max Health"]
		GameManager.player_health_changed.emit(current_health)

func receive_damage(id : int = 0, damage : int = 0) -> void:
	
	if !parent.can_hurt:
		return
	
	if parent.is_dead:
		return
	
	#if !multiplayer.is_server():
	#	return
	
	current_health -= damage
	
	current_health = maxi(current_health, 0)
	#send to parent to change to the appropriate state
	damage_applied.emit(current_health,damage)
	
	if parent and parent is Player:
		stats_component.health_changed.emit(current_health, stats_component.get_player_max_health())
	
	if parent and parent is TestEnemy:
		parent.last_player_id = id
		print(parent.last_player_id)
		if current_health <= 0:
			GameManager.enemy_died.emit(parent)
		else:
			print("This is sender id: %s" % id)
			print("REMAINING HEALTH %s" % current_health)
			GameManager.enemy_hurt.emit(parent)
	
