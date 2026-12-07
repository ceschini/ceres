extends Area2D

var animated_sprite_2d: AnimatedSprite2D
var max_frame := 3
signal ship_collision
signal split


func spawn_random_aster() -> void:
	var rng := RandomNumberGenerator.new()
	animated_sprite_2d = $AnimatedSprite2D
	# random frame_sprite
	var starting_frame = rng.randi_range(0, 2)
	animated_sprite_2d.frame = starting_frame


func treat_collision() -> void:
	var curr_frame = animated_sprite_2d.frame
	apply_scale(Vector2(0.5, 0.5))
	if curr_frame == 0:
		animated_sprite_2d.frame = 2
		split.emit()
	elif curr_frame == max_frame:
		queue_free()
	else:
		animated_sprite_2d.frame += 1
		split.emit()
	


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_random_aster()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	treat_collision()


func _on_body_entered(body: Node2D) -> void:
	treat_collision()
	ship_collision.emit()
