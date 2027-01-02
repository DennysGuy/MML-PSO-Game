class_name EquipmentComponent extends Node

@export var parent : Entity

@export var attack_component : AttackComponent
@export var right_hand_connection_point : Node3D

@export var equipped_weapon : WeaponInstance
@export var secondary_weapon : WeaponInstance

var weapon_scene : Node3D

func _ready() -> void:
	equip_weapon(equipped_weapon)

func equip_weapon(weapon_instance : WeaponInstance) -> void:
	
	if not parent is TestEnemy:
		attack_component.hit_box = null
	
	var weapon_data : WeaponData = weapon_instance.weapon_data
	var weapon = null
	
	if weapon_data.weapon_scene:
		weapon  = weapon_data.weapon_scene.instantiate()
		weapon_scene = weapon
	
		if right_hand_connection_point.get_child(0):
			right_hand_connection_point.get_child(0).queue_free()
		
		right_hand_connection_point.add_child(weapon)
	
	if weapon_data.weapon_type == weapon_data.WEAPON_TYPE.ENERGY_SWORD_SHIELD or weapon_data.weapon_type == weapon_data.WEAPON_TYPE.LONG_SWORD:
		weapon.hit_box.parent = parent
		attack_component.hit_box = weapon_scene.hit_box
	
@rpc("authority", "call_local", "reliable")
func swap_weapons() -> void:
	var stored_weapon : WeaponInstance = equipped_weapon
	equipped_weapon = secondary_weapon
	secondary_weapon = stored_weapon
	equip_weapon(equipped_weapon)

'''
Components to be made

- helmet
- top
- bottom
- gloves
- shoes
- cape

- outfit?

'''
