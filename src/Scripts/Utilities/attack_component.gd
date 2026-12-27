class_name AttackComponent extends Node

@export var hit_box : HitBox
@export var damage : int = 10
var can_attack : bool = true

#need to figure out cool down?

func start_attack() -> void:
	if hit_box:
		hit_box.activate(damage)
		can_attack = false

func finish_attack() -> void:
	if hit_box:
		hit_box.deactivate()
	#if there was a cooldown here, we would activate it and set can_attack to false
