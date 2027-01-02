class_name StatsComponent extends Node

signal health_changed(value : int, max_health : int)
signal xp_awarded(value : int)

const XP_MULTIPLIER_FACTOR : float = 1.2
const BASE_XP_AMOUNT : int = 50

var player_stats : Dictionary = {
	"Player Name": "Joseph Galorny",
	"Level": 1,
	"Current XP": 0,
	"Needed XP": 50,
	"Max Health": 100,
	"AP": 0,
	"PDEF": 0,
	"EDEF": 0,
	"Crit Chance": 0,
	"Crit Damage": 1.5,
	"Health Points": 100,
	"Energy Points": 100,
	"Swift": 0,
	"Accuracy": 0,
}

var player_attributes : Dictionary = {
	"Strength": 2,
	"Intellect": 1,
	"Dexterity": 2,
	"Luck":1,
	"Vitality":1
}

func get_strength_level() -> int:
	return player_attributes["Strength"]

func get_intellect_level() -> int:
	return player_attributes["Intellect"]

func get_dex_level() -> int:
	return player_attributes["Dexterity"]
	
func get_luck_level() -> int:
	return player_attributes["Luck"]

func get_player_name() -> String:
	return player_stats["Player Name"]

func get_player_level() -> int:
	return player_stats["Level"]

func get_vitality_level() -> int:
	return player_attributes["Vitality"]

func get_player_xp() -> String:
	var xp : String = "[%s/%s]" % [player_stats["Current XP"], player_stats["Needed XP"]]
	return xp

func get_player_max_health() -> int:
	return player_stats["Max Health"]

func get_player_ap() -> int:
	return player_stats["AP"]

func get_player_pdef() -> float:
	return player_stats["PDEF"]

func get_player_edef() -> float:
	return player_stats["EDEF"]

func get_player_crit_chance() -> float:
	return player_stats["Crit Chance"]

func get_player_crit_damage() -> float:
	return player_stats["Crit Damage"]

func get_player_energy_points() -> int:
	return player_stats["Energy Points"]

func get_player_swift() -> float:
	return player_stats["Swift"]

func get_player_accuracy() -> float:
	return player_stats["Accuracy"]

func award_xp(id : int, amount : int) -> void:
	
	if id != multiplayer.get_remote_sender_id():
		return
	
	player_stats["Current XP"] += amount
	print("THIS IS CURRENT XP for %s : %s" % [multiplayer.get_remote_sender_id(), player_stats["Current XP"]])
	
	if player_stats["Current XP"] >= player_stats["Needed XP"]:
		player_stats["Level"] += 1
		player_stats["AP"] += 3
		player_stats["Current XP"] = abs(float(player_stats["Current XP"] - player_stats["Needed XP"]))
		player_stats["Needed XP"] = float(BASE_XP_AMOUNT * pow(XP_MULTIPLIER_FACTOR, player_stats["Level"]))
		health_changed.emit(player_stats["Max Health"],player_stats["Max Health"])
		#PlayerStats.player_stats["Ability Points"] += 3
	sync_xp.rpc(player_stats["Current XP"], player_stats["Needed XP"], player_stats["Level"], amount, player_stats["AP"])
	#xp_awarded.emit(amount)
	
@rpc("any_peer", "call_local", "reliable")
func sync_xp(current_xp : int, needed_xp : int, level : int, amount : int, ap : int) -> void:

	#print("SYNC XP EXECUTED")
	#print("Local peer: ", multiplayer.get_unique_id())
	#print("Stats instance: ", get_instance_id())
	#print("XP connections: ", xp_awarded.get_connections().size())

	player_stats["Current XP"] = current_xp
	player_stats["Needed XP"] = needed_xp
	player_stats["Level"] = level
	player_stats["AP"] = ap

	xp_awarded.emit(amount)

@rpc("authority", "call_remote", "reliable")
func notify_xp_awarded(amount : int) -> void:
	xp_awarded.emit(amount)
