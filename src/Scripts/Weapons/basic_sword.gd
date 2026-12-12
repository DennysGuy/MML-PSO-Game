class_name BasicSword extends Node3D

@export var hit_box : HitBox
@onready var trail_3d: Trail3D = $Trail3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func enable_trail() -> void:
	trail_3d.emitting = true

func disable_trail() -> void:
	trail_3d.emitting = false
