extends Area2D

@onready var explosion_sprite_2d: AnimatedSprite2D = $ExplosionSprite2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var max_frame := 3
var speed : int
var direction_x: float
var starting_y: float
var up_or_down := [-1, 1]
var y_dir: int = up_or_down[randi() % up_or_down.size()]
signal ship_collision
signal split


func spawn_up() -> void:
	# random speed and angle
	var rng := RandomNumberGenerator.new()
	speed = rng.randi_range(100, 200)
	direction_x = rng.randf_range(-0.2, 0.2)
	# start position
	var side = rng.randi_range(0, 1)
	var random_x: float
	if side:
		# spawn left side
		random_x = rng.randi_range(0, 600)
	else:
		# spawn right side
		random_x = rng.randi_range(1300, 1918)
	position = Vector2(random_x, -50.0)


func spawn_down() -> void:
	var rng := RandomNumberGenerator.new()
	# random speed and angle
	speed = rng.randi_range(100, 200)
	direction_x = rng.randf_range(-0.2, 0.2)
	# start position
	var side = rng.randi_range(0, 1)
	var random_x: float
	if side:
		# spawn left side
		random_x = rng.randi_range(0, 600)
	else:
		# spawn right side
		random_x = rng.randi_range(1300, 1918)
	position = Vector2(random_x, 1120.0)


func spawn_random_aster() -> void:
	# random frame_sprite
	var rng := RandomNumberGenerator.new()
	var starting_frame = rng.randi_range(0, 2)
	animated_sprite_2d.frame = starting_frame
	if starting_frame == 2:
		apply_scale(Vector2(5.0, 5.0))
	else:
		apply_scale(Vector2(10.0, 10.0))
	if y_dir:
		spawn_up()
	else:
		spawn_down()


func explode() -> void:
	animated_sprite_2d.hide()
	scale = (Vector2(7.0, 7.0))
	explosion_sprite_2d.show()
	explosion_sprite_2d.play()
	$ExplosionTimer.start()
	speed = 0


func treat_collision() -> void:
	var curr_frame = animated_sprite_2d.frame
	apply_scale(Vector2(0.5, 0.5))
	if curr_frame == 0:
		animated_sprite_2d.frame = 2
		speed += 100
		split.emit()
	elif curr_frame == max_frame:
		explode()
	else:
		animated_sprite_2d.frame += 1
		speed += 100
		split.emit()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_random_aster()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2(direction_x, 1.0) * speed * delta * y_dir


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	treat_collision()


func _on_body_entered(_body: Node2D) -> void:
	print("body entered!:", _body)
	print("posicao da nave:", _body.global_position)
	print("posicao do asteroide:", global_position)
	treat_collision()
	ship_collision.emit()


func _on_explosion_timer_timeout() -> void:
	queue_free()
