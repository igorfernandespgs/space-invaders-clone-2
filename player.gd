@icon ("res://addons/at-icons/node2d/human.svg")
class_name Player extends Node2D

@export var bullet_scene: PackedScene
@export var speed: int = 100

var bullet_offset: int = 30
var bullet_instance: Bullet
var game_instance: Game

func _ready() -> void:
	game_instance = get_parent() as Game

func _process(delta: float) -> void:
	if Input.is_action_pressed("move_left"):
		if position.x >= game_instance.world_left_limit:
			position.x -= speed * delta
	elif Input.is_action_pressed("move_right"):
		if position.x <= game_instance.world_right_limit:
			position.x += speed * delta
	if Input.is_action_just_pressed("shoot"):
		if bullet_instance:
			return
		var new_bullet: Bullet = bullet_scene.instantiate()
		bullet_instance = new_bullet
		get_tree().get_first_node_in_group("game").add_child(bullet_instance)
		bullet_instance.position = position
		bullet_instance.position.y -= bullet_offset
		
