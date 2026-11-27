# TODO: CamelCase! SimpleEnemies
class_name simpleEnemies extends Node2D

@export var move_speed: int = 20

# NOTE: Ao invés de usar static/estado global
# avisar que um inimigo morreu por signals
func _ready() -> void:
	for child in get_children():
		if child is Enemy:
			child.tree_exited.connect(_on_enemy_killed)

func _process(delta: float) -> void:
	position.x += move_speed * delta

func _on_enemy_killed():
	pass
	# add score
