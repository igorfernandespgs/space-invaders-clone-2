@icon ("res://addons/at-icons/node2d/ghost.svg")
class_name Enemy extends Node2D

var size: Vector2i

@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	size = sprite_2d.texture.get_size()


func die():
	print("enemy %s hit" % [self.name])
	queue_free()
