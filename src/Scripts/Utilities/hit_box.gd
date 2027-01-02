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
	
	if parent is Player and area.get_parent() is Player:
		return
	
	if area.get_parent() is TestEnemy and parent is TestEnemy:
		return
	
	if area.get_parent() is TestEnemy and parent is Player:
		var area_parent : TestEnemy = area.get_parent()
		area_parent.player = parent
	
	hit_targets.append(area)
	if parent is Player:
		damage = parent.attack_component.calculate_player_damage()
		area.receive_damage(parent.get_multiplayer_authority(), damage)
		area.get_parent().player = parent
	else:
		
		damage = parent.attack_component.calculate_damage()
		area.receive_damage(0,damage)
	


	
