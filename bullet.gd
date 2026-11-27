@icon ("res://addons/at-icons/node2d/bullet.svg")
class_name Bullet extends Node2D

@export var speed = 250

var area: Area2D


func _ready() -> void:
	area = $Area2D
	area.area_entered.connect(_on_area_entered)


func _process(delta: float) -> void:
	position.y += speed * -1 * delta


func _on_area_entered(other: Area2D) -> void:
	var entity: Node2D = other.get_parent()
	if entity.has_method("die"):
		entity.die()
	queue_free()
