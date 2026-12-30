class_name StatsComponent extends Node

signal health_changed(value : int)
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

func award_xp(id : int, amount : int) -> void:
	player_stats["Current XP"] += amount
	print("THIS IS CURRENT XP for %s : %s" % [multiplayer.get_remote_sender_id(), player_stats["Current XP"]])
	if player_stats["Current XP"] >= player_stats["Needed XP"]:
		player_stats["Level"] += 1
		player_stats["Current XP"] = abs(float(player_stats["Current XP"] - player_stats["Needed XP"]))
		player_stats["Needed XP"] = float(BASE_XP_AMOUNT * pow(XP_MULTIPLIER_FACTOR, player_stats["Level"]))
		#PlayerStats.player_stats["Ability Points"] += 3
	sync_xp.rpc(player_stats["Current XP"], player_stats["Needed XP"], player_stats["Level"], amount)
	#xp_awarded.emit(amount)
	
@rpc("any_peer", "call_local", "reliable")
func sync_xp(current_xp : int, needed_xp : int, level : int, amount : int) -> void:

	#print("SYNC XP EXECUTED")
	#print("Local peer: ", multiplayer.get_unique_id())
	#print("Stats instance: ", get_instance_id())
	#print("XP connections: ", xp_awarded.get_connections().size())

	player_stats["Current XP"] = current_xp
	player_stats["Needed XP"] = needed_xp
	player_stats["Level"] = level

	xp_awarded.emit(amount)

@rpc("authority", "call_remote", "reliable")
func notify_xp_awarded(amount : int) -> void:
	xp_awarded.emit(amount)
