class_name State
extends Node

@export var animation_name: String

@export var animation_duration : float

@export var move_speed : int = 200

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var parent
@export var buffer_time : float = 60
var buffer_timer : float
@export var state_time : float = 60

var relevant_button_pressed : bool = false

func enter() -> void:
	parent.animation_player.play(animation_name)

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	return null
