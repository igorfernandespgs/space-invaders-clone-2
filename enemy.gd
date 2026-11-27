@icon ("res://addons/at-icons/node2d/ghost.svg")
class_name Enemy extends Node

func die():
	print("enemy %s hit" % [self.name])
	Game.add_score(10)
	queue_free()
