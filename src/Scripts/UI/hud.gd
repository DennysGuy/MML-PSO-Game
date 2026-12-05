extends CanvasLayer

@onready var health_bar: ProgressBar = $HealthBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.player_health_changed.connect(update_health_bar)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_health_bar(value : int) -> void:
	health_bar.value = value
