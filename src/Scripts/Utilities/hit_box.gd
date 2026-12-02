class_name HitBox extends Area3D

@export var parent : Node

var damage : int = 10
var hit_targets : Array[Node] = []

#new damage doesn't really make sense here.. probably will need to calculate damage elsewhere
func activate(new_damage : int = 10) -> void:
	damage = new_damage
	hit_targets.clear()
	monitoring = true
	var collision : CollisionShape3D = get_child(0)
	collision.disabled = false

func deactivate() -> void:
	monitoring = false
	var collision : CollisionShape3D = get_child(0)
	collision.disabled = true


func _on_area_entered(area: Area3D) -> void:
	if area.get_parent() == parent:
		return
	
	if not area is HurtBox:
		return
	
	if area in hit_targets:
		return
	
	hit_targets.append(area)
	
	area.receive_damage(damage)
