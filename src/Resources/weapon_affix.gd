class_name WeaponAffix extends Resource

enum AFFIX_TYPE {PREFIX, SUFFIX}
@export var affix_type : AFFIX_TYPE = AFFIX_TYPE.PREFIX

enum STAT_TYPE {ATTACK_DAMAGE, ATTACK_SPEED, ATTACK_RANGE, ACCURACY, CRIT_CHANCE, CRIT_DAMAGE, STAGGER_CHANCE}
@export var stat_type : STAT_TYPE = STAT_TYPE.ATTACK_DAMAGE

@export var affix_name : String
@export_multiline var description : String
@export var modifier_value : float
@export var is_percentage : bool
