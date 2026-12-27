extends CanvasLayer

@onready var health_bar: ProgressBar = $HealthBar
@onready var energy_bar: ProgressBar = $EnergyBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.player_health_changed.connect(update_health_bar)
	GameManager.energy_depleted.connect(update_energy_bar)
	energy_bar.max_value = GameManager.energy_tank
	energy_bar.value = GameManager.energy_tank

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
