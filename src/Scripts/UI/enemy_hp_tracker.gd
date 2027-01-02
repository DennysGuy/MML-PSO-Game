class_name EnemyHPTracker extends Panel

@onready var enemy_name_label: Label = $EnemyNameLabel
@onready var enemy_hp_bar: ProgressBar = $EnemyHPBar
@onready var enemy_hp_label: Label = $EnemyHP

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.enemy_locked_on.connect(update_enemy_hp_tracker)
	GameManager.lock_on_released.connect(hide_enemy_hp_tracker)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_enemy_hp_tracker(enemy_name : String, enemy_hp : int, enemy_max_hp : int) -> void:
	show()
	enemy_hp_label.text = "HP [%s/%s]" % [enemy_hp, enemy_max_hp]
	enemy_name_label.text = enemy_name
	enemy_hp_bar.max_value = enemy_max_hp
	enemy_hp_bar.value = enemy_hp

func hide_enemy_hp_tracker() -> void:
	hide()
