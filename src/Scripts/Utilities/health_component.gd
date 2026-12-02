class_name HealthComponent extends Node

@export var max_health : int = 100
var current_health : int

signal damage_applied(current_health : int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_health = max_health

func receive_damage(damage : int) -> void:
	current_health -= damage
	
	current_health = maxi(current_health, 0)
	#send to parent to change to the appropriate state
	damage_applied.emit(current_health)
