## Handles the group of enemies that moves toward the player
@icon ("res://addons/at-icons/node2d/dot_grid.svg")
class_name EnemyGroup extends Node2D

signal enemy_in_group_died(enemy: Enemy, points_to_add: int)

# TODO: mudar para onready com %
@export var move_timer: Timer
@export var seconds_to_wait_after_vertical_move: float = 0.5
@export var points_to_add_on_enemy_kill: int = 10
@export var horizontal_pixels_to_move_on_timer_tick: int = 20
## Amount to move down
@export var vertical_pixels_to_move_on_world_limit_hit: int = 20


func _ready() -> void:
	# TODO: comentário resumo
	for child in get_children():
		if child is not Enemy:
			continue
		child.tree_exited.connect(
			_on_enemy_killed.bind(child, points_to_add_on_enemy_kill)
		)
	# TODO: comentário resumo
	if not move_timer:
		push_warning("No move timer configured for %s, the enemies in this group
		will not move" % [self.name])
		return
	move_timer.timeout.connect(_on_move_timer_timeout)

func _on_enemy_killed(enemy: Enemy, points_to_add: int) -> void:
	enemy_in_group_died.emit(enemy, points_to_add)

func _on_move_timer_timeout() -> void:
	var game: Game = get_tree().get_first_node_in_group("game")
	var invert_direction: bool = false
	
	# Iterate each enemy
	for child in get_children():
		if child is not Enemy:
			continue
		# Assign state variables to check which decision to make
		var right_position_limit: int = game.world_right_limit - child.size.x
		var left_position_limit:int = game.world_left_limit + child.size.x
		var hit_left_limit = child.global_position.x <= left_position_limit
		var hit_right_limit = child.global_position.x >= right_position_limit
		# If in screen limit, invert direction
		if hit_left_limit or hit_right_limit:
			position.y -= vertical_pixels_to_move_on_world_limit_hit * -1
			invert_direction = true
	# move down
	await get_tree().create_timer(seconds_to_wait_after_vertical_move).timeout
	if invert_direction:
		horizontal_pixels_to_move_on_timer_tick *= -1
	# move horizontaly
	position.x += horizontal_pixels_to_move_on_timer_tick
