class_name HurtBox extends Area3D

@export var parent : Node

@export var health_component : HealthComponent

func receive_damage(damage) -> void:
	health_component.receive_damage(damage)
