class_name WeaponData extends Resource

@export_group("Meta Data")
@export var weapon_id : int
@export var weapon_name : String
@export var weapon_level : int
@export_multiline var weapon_description : String
enum  WEAPON_TYPE {ENERGY_SWORD_SHIELD, PLASMA_PISTOL, LONG_SWORD, ENEMY_WEAPON}
@export var weapon_type : WEAPON_TYPE = WEAPON_TYPE.ENERGY_SWORD_SHIELD
enum RARITY {COMMON, UNCOMMON, RARE, ULTRA_RARE, LEGENDARY}
@export var rarity : RARITY = RARITY.COMMON
@export var weapon_scene : PackedScene

@export_group("Weapon Stats")
@export var attack_damage : int
enum DAMAGE_TYPE {PHYSICAL, ENERGY}
@export var damage_type : DAMAGE_TYPE = DAMAGE_TYPE.PHYSICAL
@export var attack_range : float
@export var crit_chance : float
@export var crit_damage : float
@export var attack_speed : float = 1.0
@export var stagger_chance : float
@export var accuracy : float
@export var energy_consumption : float

#place holder stat names
enum STAT_SCALE {STRENGTH, DEXTERITY, LUCK, INTELLIGENCE}
@export var stat_scaling : STAT_SCALE = STAT_SCALE.STRENGTH
@export var scale_multiplier : float = 0.0
#we can figure out scaling later - like which stats a weapon's attack damage scales off of 
#for instance if it scales off of strength, dex, luck, etc (whatever stats we decide to use for this).
