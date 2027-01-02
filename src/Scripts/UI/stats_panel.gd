class_name StatsPanel extends Panel

@export var stats_component : StatsComponent
@export var attack_component : AttackComponent
@onready var ability_points: Label = $AbilityPoints
@onready var attributes: Label = $Attributes
@onready var stats: Label = $StatsPanel/Stats

@onready var buttons_container: VBoxContainer = $ButtonsContainer


func _ready() -> void:
	update_panel()

func _physics_process(delta: float) -> void:
	pass

func update_ability_points() -> void:
	ability_points.text = "Ability Points: %s" % stats_component.player_stats["AP"]

func update_attributes() -> void:
	attributes.text = '''
	Strength: %s
	Dexterity: %s
	Luck: %s
	Intellect: %s
	Vitality: %s
	''' % [
		stats_component.get_strength_level(),
		stats_component.get_dex_level(),
		stats_component.get_luck_level(),
		stats_component.get_intellect_level(),
		stats_component.get_vitality_level()
	]

func update_stats() -> void:
	stats.text = '''
	Name: %s
	Level: %s
	XP: %s
	Attack: %s
	Health: %s
	PDEF: %s
	EDEF: %s
	Crit Chance: %s%%
	Crit Damage: %s%%
	Swift: %s
	Accuracy: %s
	''' % [
		stats_component.get_player_name(),
		stats_component.get_player_level(),
		stats_component.get_player_xp(),
		attack_component.get_attack_range(),
		stats_component.get_player_max_health(),
		stats_component.get_player_pdef(),
		stats_component.get_player_edef(),
		stats_component.get_player_crit_chance() * 100,
		stats_component.get_player_crit_damage() * 100,
		stats_component.get_player_swift() * 100,
		stats_component.get_player_accuracy() * 100
	]

func update_stats_button_container() -> void:
	if stats_component.player_stats["AP"] <= 0:
		for child in buttons_container.get_children():
			child.hide()
	else:
		for child in buttons_container.get_children():
			child.show()

func _on_strength_button_button_up() -> void:
	stats_component.player_attributes["Strength"] += 1
	stats_component.player_stats["PDEF"] += 1
	stats_component.player_stats["Crit Damage"] += 0.05
	stats_component.player_stats["AP"] -= 1
	update_panel()

func _on_dexterity_button_button_up() -> void:
	stats_component.player_attributes["Dexterity"] += 1
	stats_component.player_stats["AP"] -= 1
	update_panel()

func _on_luck_button_button_up() -> void:
	stats_component.player_attributes["Luck"] += 1
	stats_component.player_stats["Crit Chance"] += 0.05
	stats_component.player_stats["Accuracy"] += 0.05
	stats_component.player_stats["AP"] -= 1
	update_panel()

func _on_intellect_button_button_up() -> void:
	stats_component.player_attributes["Intellect"] += 1
	stats_component.player_stats["EDEF"] += 1
	stats_component.player_stats["AP"] -= 1
	update_panel()

func update_panel() -> void:
	update_ability_points()
	update_attributes()
	update_stats_button_container()
	update_stats()


func _on_vitality_button_button_up() -> void:
	stats_component.player_attributes["Vitality"] += 1
	stats_component.player_stats["Max Health"] += 25
	stats_component.player_stats["AP"] -= 1
	stats_component.health_changed.emit(stats_component.player_stats["Max Health"],stats_component.player_stats["Max Health"])
	update_panel()
