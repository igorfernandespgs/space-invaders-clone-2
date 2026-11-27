class_name simpleEnemies extends Node2D

@export var move_speed: int = 20

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	position.x += move_speed * delta
