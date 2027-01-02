class_name PlayerShoot extends State

@export var idle_state : State

func enter() -> void:
	parent.play_animation(&"ShootStationary")
	parent.animation_player.speed_scale = 1.2
	parent.state_timer.wait_time = 0.3
	parent.state_timer.start()
	buffer_timer = buffer_time
	GameManager.current_energy -= parent.equipment_component.equipped_weapon.weapon_data.energy_consumption
	GameManager.energy_depleted.emit()
	if !parent.locked_on_enemy:
		parent.model.rotation.y = atan2(parent.last_movement_direction.x,parent.last_movement_direction.z)
	else:
		parent.rotate_player_to_locked_on_target()

func exit() -> void:
	parent.animation_player.speed_scale = 1.0
	buffer_timer = 0
	parent.animation_player.stop()
	relevant_button_pressed = false

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	buffer_timer -= 5 * _delta
	if Input.is_action_just_pressed("left_click") and buffer_timer > 0:
		relevant_button_pressed = true
	
	if parent.state_timer.time_left <= 0:
		
		if relevant_button_pressed and GameManager.current_energy >= parent.equipment_component.equipped_weapon.weapon_data.energy_consumption:
			parent.play_animation(&"Idle")
			return self
		
		return idle_state
	
	return null
