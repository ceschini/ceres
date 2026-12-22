extends Node

var score
var screen_size
var randx
var randy
@onready var player: CharacterBody2D = $player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_tree().root.get_viewport().get_visible_rect().size
	print(screen_size)
	new_game()

func _physics_process(_delta:float) -> void:
	manage_player_bounds()

func new_game() -> void:
	score = 0
	player.start($StartPosition.position)

func manage_player_bounds() -> void:
	var old_x = player.global_position[0]
	var old_y = player.global_position[1]
	if old_x < -30:
		player.global_position[0] = screen_size[0]
	elif old_x > 1940:
		player.global_position[0] = 0
	if old_y < -30:
		player.global_position[1] = screen_size[1]
	elif old_y > 1090:
		player.global_position[1] = 0

func _on_player_power() -> void:
		randx = randf_range(0, screen_size[0])
		randy = randf_range(0, screen_size[1])
		player.global_position = Vector2(randx, randy)


func _on_asteroid_ship_collision() -> void:
	# Aumentar pontos
	pass # Replace with function body.


func _on_player_hit() -> void:
	# Tirar uma vida
	pass # Replace with function body.
