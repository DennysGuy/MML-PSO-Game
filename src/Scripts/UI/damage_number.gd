class_name DamageNumber extends Node3D

@export var label_3d: Label3D


func _ready() -> void:
	label_3d.no_depth_test = true
	pop_in()

func _process(_delta : float) -> void:
	pass

func _physics_process(delta: float) -> void:
	label_3d.position.y += 0.01

func _on_timer_timeout() -> void:
	queue_free()

func pop_in() -> void:
	tween_scale(Vector3(1.5,1.5,1.5),0.2)
	await get_tree().create_timer(0.2).timeout
	tween_scale(Vector3.ONE,0.2)

func tween_scale(size : Vector3, duration : float) -> void:
	var tween : Tween = create_tween()
	tween.tween_property(label_3d, "scale", size, duration)
	
