## Handles the group of enemies that moves toward the player
@icon ("res://addons/at-icons/node2d/dot_grid.svg")
class_name EnemySwarm extends Node2D

signal enemy_in_group_died(enemy: Enemy, points_to_add: int)

@export var seconds_to_wait_after_vertical_move: float = 0.5
@export var horizontal_pixels_to_move_on_timer_tick: int = 20
## Amount to move down
@export var vertical_pixels_to_move_on_world_limit_hit: int = 20


@onready var move_timer: Timer = %MoveTimer

var game: Game
var enemy_groups: Array[EnemyGroup]

func _ready() -> void:
	# Search all child nodes for EnemyGroups so we can configure
	# the on_enemy_killed signal event for each enemy killed.
	# And populate enemy_groups variable
	for child in get_children():
		if child is not EnemyGroup:
			continue
		var enemy_group: EnemyGroup = child
		for enemy in enemy_group.get_children():
			enemy.tree_exited.connect(
				_on_enemy_killed.bind(enemy, enemy_group.points_to_add_on_enemy_kill)
			)
		enemy_groups.append(enemy_group)
	# Configure the move timer timeout event callback
	if not move_timer:
		push_warning("No move timer configured for %s, the enemies in this group
		will not move" % [self.name])
		return
	move_timer.timeout.connect(_on_move_timer_timeout)
	
	# Populate variables that will be used throughout the game
	game = get_tree().get_first_node_in_group("game")


func _on_enemy_killed(enemy: Enemy, points_to_add: int) -> void:
	enemy_in_group_died.emit(enemy, points_to_add)


func _on_move_timer_timeout() -> void:
	var invert_direction: bool = false
	
	# Iterate all enemies in each enemy group and calculate the current position
	# I don't like that it got a O(n²) complexity, but it is ok for now
	for enemy_group: EnemyGroup in enemy_groups:
		for enemy: Enemy in enemy_group.get_children():
			# Assign state variables to check which decision to make
			var right_position_limit: int = game.world_right_limit - enemy.size.x
			var left_position_limit:int = game.world_left_limit + enemy.size.x
			var hit_left_limit = enemy.global_position.x <= left_position_limit
			var hit_right_limit = enemy.global_position.x >= right_position_limit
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
