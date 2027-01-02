class_name AttackComponent extends Node

@export var hit_box : HitBox
@export var damage : int = 10
@export var equipment_component : EquipmentComponent
@export var stats_component : StatsComponent
var can_attack : bool = true

#need to figure out cool down?

func start_attack() -> void:
	if hit_box:
		hit_box.activate(damage)
		can_attack = false

func finish_attack() -> void:
	if hit_box:
		hit_box.deactivate()
	#if there was a cooldown here, we would activate it and set can_attack to false

func calculate_player_damage() -> int:
	var attribute_level : int = 0
	#print(equipment_component.equipped_weapon)
	match equipment_component.equipped_weapon.weapon_data.stat_scaling:
		0:
			attribute_level = stats_component.player_attributes["Strength"]
		1:
			attribute_level = stats_component.player_attributes["Dexterity"]
		2:
			attribute_level = stats_component.player_attributes["Luck"]
		3:
			attribute_level = stats_component.player_attributes["Intellect"]
	damage = equipment_component.equipped_weapon.weapon_data.attack_damage + (attribute_level * equipment_component.equipped_weapon.weapon_data.scale_multiplier)
	#print("This is damage %s" % damage)
	return randi_range(damage-3,damage+2)

func calculate_damage() -> int:
	damage = equipment_component.equipped_weapon.weapon_data.attack_damage
	return randi_range(damage-2,damage+2)

func get_base_damage() -> int:
	var attribute_level : int = 0
	#print(equipment_component.equipped_weapon)
	match equipment_component.equipped_weapon.weapon_data.stat_scaling:
		0:
			attribute_level = stats_component.player_attributes["Strength"]
		1:
			attribute_level = stats_component.player_attributes["Dexterity"]
		2:
			attribute_level = stats_component.player_attributes["Luck"]
		3:
			attribute_level = stats_component.player_attributes["Intellect"]
	damage = equipment_component.equipped_weapon.weapon_data.attack_damage + (attribute_level * equipment_component.equipped_weapon.weapon_data.scale_multiplier)
	#print("This is damage %s" % damage)
	return damage

func get_attack_range() -> String:
	var attack_range : String = "[%s - %s]" % [get_base_damage()-2, get_base_damage()+2]
	return attack_range
