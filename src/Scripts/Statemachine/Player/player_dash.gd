class_name PlayerDash extends State

var dash_duration : float = 3.0
var dash_timer : float = 3.0
var dash_direction : Vector3

@export var idle_state : State
@export var sword_swing_1 : State
@export var shoot_state : State

func enter() -> void:
	parent.dash_trail.emitting = true
	parent.set_last_move_direction()
	dash_timer = 2.5
	parent.model.rotation.y = atan2(parent.last_movement_direction.x,parent.last_movement_direction.z)
	dash_direction = parent.model.transform.basis.z
	dash_timer = dash_duration
	parent.play_animation(&"Dash")

func exit() -> void:
	parent.dash_trail.emitting = false
	relevant_button_pressed = false
	parent.dash_button_pressed = false

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	dash_timer -= 10*_delta
	
	if Input.is_action_just_pressed("left_click"):
		relevant_button_pressed = true
	
	if dash_timer > 0:
		parent.velocity.x = dash_direction.x * parent.dash_speed 
		parent.velocity.z = dash_direction.z * parent.dash_speed
	else:
		if relevant_button_pressed:
			if parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.ENERGY_SWORD_SHIELD or parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.LONG_SWORD:
				return sword_swing_1
			elif parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.PLASMA_PISTOL and GameManager.current_energy >= parent.equipment_component.equipped_weapon.weapon_data.energy_consumption:
				return shoot_state
		
		return idle_state
		
	parent.set_last_move_direction()
	
	parent.move_and_slide()
	
	return null
