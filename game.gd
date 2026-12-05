class_name Game extends Node2D

@export var world_left_limit: int = 20
@export var world_right_limit: int = 1132

var player_points: int = 0


func _on_simple_enemies_enemy_in_group_died(enemy: Enemy, points_to_add: int) -> void:
	print("Simple Enemy %s died, %s points added to score" % [
		enemy.name, points_to_add
	])
	player_points += points_to_add
	print("current score: %s\n" % [player_points])
