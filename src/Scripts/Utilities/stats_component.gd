class_name StatsComponent extends Node

signal health_changed(value : int)
signal xp_awarded(value : int)

const XP_MULTIPLIER_FACTOR : float = 1.2
const BASE_XP_AMOUNT : int = 50

func award_xp(amount : int) -> void:
	PlayerStats.player_stats["Current XP"] += amount
	
	if PlayerStats.player_stats["Current XP"] >= PlayerStats.player_stats["Needed XP"]:
		PlayerStats.player_stats["Level"] += 1
		PlayerStats.player_stats["Current XP"] = abs(float(PlayerStats.player_stats["Current XP"] - PlayerStats.player_stats["Needed XP"]))
		PlayerStats.player_stats["Needed XP"] = float(BASE_XP_AMOUNT * pow(XP_MULTIPLIER_FACTOR, PlayerStats.player_stats["Level"]))
		#PlayerStats.player_stats["Ability Points"] += 3
	
	xp_awarded.emit(amount)
