class_name BasicEnemyDead extends State


func enter() -> void:
	GameManager.enemy_died.emit(parent)
	parent.play_animation(&"death werewolf_002")
	parent.timer.wait_time = 2.0
	parent.timer.start()
	parent.can_hurt = false
	parent.collision_shape_3d.disabled = true
	parent.is_dead = true
	var player_id : int = parent.last_player_id
	if multiplayer.is_server():
		GameManager.award_xp(player_id, parent.xp)
	else:
		GameManager.request_xp_reward.rpc_id(1,player_id, parent.xp)

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> State:
	return null

func process_frame(_delta: float) -> State:
	return null

func process_physics(_delta: float) -> State:
	if parent.timer.time_left <= 0:
		parent.queue_free()

	return null
