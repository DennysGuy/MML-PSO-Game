class_name PlayerIdle extends State

@export var run_state : State
@export var dash_state : State
@export var sword_swing_1 : State
@export var shoot_state : State

func enter() -> void:
	parent.play_animation(&"Idle")
	parent.velocity.z = 0
	parent.velocity.x = 0
func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if Input.is_action_just_pressed("jump"):
		return dash_state
	
	if Input.is_action_just_pressed("main_weapon_attack"):
		#check the weapon type we have equipped and return the expected state
		if parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.ENERGY_SWORD_SHIELD or parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.LONG_SWORD:
			return sword_swing_1
		elif parent.equipment_component.equipped_weapon.weapon_data.weapon_type == WeaponData.WEAPON_TYPE.PLASMA_PISTOL and GameManager.current_energy >= parent.equipment_component.equipped_weapon.weapon_data.energy_consumption:
			return shoot_state
	
	var raw_input := Input.get_vector("move_left","move_right","move_forward","move_backwards")

	if raw_input != Vector2.ZERO:
		return run_state
	
	parent.move_and_slide()
	
	return null
