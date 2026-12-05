@icon ("res://addons/at-icons/node2d/bullet.svg")
class_name Bullet extends Node2D

@export var speed = 250


func _process(delta: float) -> void:
	position.y += speed * -1 * delta


func _on_area_2d_area_entered(other: Area2D) -> void:
	var entity: Node = other.owner
	if entity is Enemy:
		entity.die()
	queue_free()
