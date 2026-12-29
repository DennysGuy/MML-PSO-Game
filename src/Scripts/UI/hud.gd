class_name HUD extends CanvasLayer

@onready var health_bar: ProgressBar = $HealthBar
@onready var energy_bar: ProgressBar = $EnergyBar
@onready var xp_bar: ProgressBar = $XPBar
@export var stats_component : StatsComponent
@onready var level_label: Label = $LevelLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if is_multiplayer_authority() and stats_component:
		stats_component.health_changed.connect(update_health_bar)
		stats_component.xp_awarded.connect(update_xp_bar)
		update_health_bar(PlayerStats.player_stats["Max Health"])
		update_xp_bar(0)
			
		GameManager.energy_depleted.connect(update_energy_bar)
		GameManager.xp_attained.connect(update_xp_bar)
		energy_bar.max_value = GameManager.energy_tank
		energy_bar.value = GameManager.energy_tank
		update_energy_bar()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if GameManager.current_energy < GameManager.energy_tank:
		GameManager.current_energy += 4.0 * delta #will replace with fill speed stat
		update_energy_bar()

func update_health_bar(value : int) -> void:
	health_bar.value = value

func update_energy_bar() -> void:
	energy_bar.value = GameManager.current_energy

func update_xp_bar(amount : int) -> void:
	xp_bar.value = PlayerStats.player_stats["Current XP"]
	xp_bar.max_value = PlayerStats.player_stats["Needed XP"]
	
	level_label.text = "Level %s [%s/%s]" % [PlayerStats.player_stats["Level"], PlayerStats.player_stats["Current XP"], PlayerStats.player_stats["Needed XP"]]
	
	
	



	
	
