class_name Entity extends CharacterBody3D


@export var state_machine : StateMachine
@export var model: Node3D

@export_group("States")
@export var hurt_state : State
@export var dead_state : State
@export var chase_state : State

@export_group("Entity Stats")
@export var health : int = 100
@export var move_speed : float = 8.0
@export var acceleration : float = 20.0
@export var deceleration : float = 120.0
@export var rotation_speed : float = 12.0
@export var jump_impulse : float = 12.0
@export var gravity : float = -30.0

@export_group("Utilities")
@export var hurt_box : HurtBox
@export var hit_box : HitBox
@export var health_component : HealthComponent
@export var attack_component : AttackComponent
@export var equipment_component : EquipmentComponent
@export var damage_number_marker : Marker3D

var can_hurt : bool = true
var can_re_enter_state : bool = false
var aggrod : bool = false
var is_dead : bool = false

@export_group("Entity Animation")
@export var animation_player : AnimationPlayer
var current_animation : String  = &""

func _ready() -> void:
	if health_component:
		health_component.damage_applied.connect(apply_damage)

func play_animation(animation_name : String) -> void:
	if current_animation == animation_name:
		return
	
	current_animation = animation_name
	
	animation_player.play(animation_name)
	sync_animation.rpc(animation_name)
	
@rpc("authority", "call_remote", "reliable")
func sync_animation(animation_name: StringName):
	animation_player.play(animation_name)

@rpc
func sync_pos(pos:Vector3) -> void:
	global_position = pos

@rpc("any_peer", "call_local", "reliable")
func change_wellness_state(current_health : int) -> void:
	if current_health <= 0:
		state_machine.change_state(dead_state)
	else:
		if hurt_state:
			state_machine.change_state(hurt_state)

func apply_damage(current_health : int, damage : int) -> void:
	spawn_damage_label.rpc(damage)
	if multiplayer.is_server():
		change_wellness_state.rpc(current_health)
	else:
		request_wellness_state.rpc_id(1, current_health)

@rpc("any_peer", "call_remote", "reliable")
func request_wellness_state(current_health : int) -> void:
	if !multiplayer.is_server():
		return
	
	change_wellness_state.rpc(current_health)

@rpc("any_peer", "call_local", "reliable")
func spawn_damage_label(damage : int = 10) -> void:
	if !damage_number_marker:
		return
	var damage_label : DamageNumber = preload("uid://m4g4ecvw13eg").instantiate()
	damage_label.label_3d.text = str(damage)
	damage_label.global_position = damage_number_marker.global_position
	get_parent().add_child(damage_label)
