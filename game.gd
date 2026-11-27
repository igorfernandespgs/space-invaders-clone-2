class_name Game extends Node2D

@export var world_left_limit: int = 20
@export var world_right_limit: int = 1132

static var score: int = 0

static func add_score(amount: int):
	score += amount
	print("new score: %s" % [score])
