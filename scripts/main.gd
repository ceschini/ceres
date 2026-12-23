extends Node

var score
var screen_size
var randx
var randy
var explosion_sprite: AnimatedSprite2D
var spawns := 5
@onready var player: CharacterBody2D = $player
var aster_scene: PackedScene = load("res://scenes/asteroid.tscn")


func spawn_asteroid() -> void:
	var aster = aster_scene.instantiate()
	$Asteroids.add_child(aster)
	aster.connect('ship_collision', _on_asteroid_ship_collision)


func new_game() -> void:
	score = 0
	player.start($StartPosition.position)
	for i in range(spawns):
		spawn_asteroid()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 1920, 1080
	screen_size = get_tree().root.get_viewport().get_visible_rect().size
	new_game()


func _physics_process(_delta:float) -> void:
	manage_bounds(player)
	for asteroid in $Asteroids.get_children():
		manage_bounds(asteroid)


func manage_bounds(obj:Object) -> void:
	var old_x = obj.global_position[0]
	var old_y = obj.global_position[1]
	if old_x < -30:
		obj.global_position[0] = screen_size[0]
	elif old_x > 1940:
		obj.global_position[0] = 0
	if old_y < -30:
		obj.global_position[1] = screen_size[1]
	elif old_y > 1090:
		obj.global_position[1] = 0

func _on_player_power() -> void:
		randx = randf_range(0, screen_size[0])
		randy = randf_range(0, screen_size[1])
		player.global_position = Vector2(randx, randy)


func player_lose_life() -> void:
	# Tirar uma vida
	pass # Replace with function body.


func _on_asteroid_ship_collision() -> void:
	player.explode()
	player_lose_life()
