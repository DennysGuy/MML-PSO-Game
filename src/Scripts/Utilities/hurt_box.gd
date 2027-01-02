class_name HurtBox extends Area3D

@export var parent : Entity

@export var health_component : HealthComponent

@rpc("any_peer", "call_remote", "reliable")
func receive_damage(id: int, damage : int) -> void:

	if parent is Entity and parent.can_hurt:
		health_component.receive_damage(id, damage)
