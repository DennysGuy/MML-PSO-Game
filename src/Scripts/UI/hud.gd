class_name HUD extends CanvasLayer

@onready var health_bar: ProgressBar = $HealthBar
@onready var energy_bar: ProgressBar = $EnergyBar
@onready var xp_bar: ProgressBar = $XPBar
@export var stats_component : StatsComponent
@onready var level_label: Label = $LevelLabel
@onready var hp_count: Label = $HPCount

@export var stats_panel : StatsPanel

var stats_panel_showing : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if is_multiplayer_authority():
		stats_component.health_changed.connect(update_health_bar)
		stats_component.xp_awarded.connect(update_xp_bar)
	update_health_bar(stats_component.player_stats["Max Health"],stats_component.player_stats["Max Health"])
	update_xp_bar(0)
	
	stats_panel.stats_component = stats_component
	
	GameManager.energy_depleted.connect(update_energy_bar)
	GameManager.xp_attained.connect(update_xp_bar)
	energy_bar.max_value = GameManager.energy_tank
	energy_bar.value = GameManager.energy_tank
	update_energy_bar()
	print("Stats instance: ", get_instance_id())
	print("XP connections: ", stats_component.xp_awarded.get_connections().size())
	print("Health connections: ", stats_component.health_changed.get_connections().size())
	print("HUD connected to: ", stats_component.get_instance_id())
	print("HUD authority: ", get_multiplayer_authority())
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if GameManager.current_energy < GameManager.energy_tank:
		GameManager.current_energy += 4.0 * delta #will replace with fill speed stat
		update_energy_bar()
	
	if Input.is_action_just_pressed("open_stats_panel"):
		toggle_stats_panel()

func update_health_bar(value : int, max_health : int) -> void:
	health_bar.max_value = max_health
	health_bar.value = value
	hp_count.text = "[%s/%s]" % [value,max_health]

func update_energy_bar() -> void:
	energy_bar.value = GameManager.current_energy

func update_xp_bar(amount : int) -> void:
	xp_bar.value = stats_component.player_stats["Current XP"]
	xp_bar.max_value = stats_component.player_stats["Needed XP"]
	
	level_label.text = "Level %s [%s/%s]" % [stats_component.player_stats["Level"], stats_component.player_stats["Current XP"], stats_component.player_stats["Needed XP"]]
	
func toggle_stats_panel() -> void:
	if stats_panel_showing:
		stats_panel.hide()
	else:
		stats_panel.update_panel()
		stats_panel.show()
	
	stats_panel_showing = !stats_panel_showing

	
	
