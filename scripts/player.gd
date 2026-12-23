extends CharacterBody2D

const MAX_SPEED := 600.0
var acceleration := 15.0
var max_frame: int
var can_rotate := true
var can_power := true
var pointer_arr: Array[Vector2]
var fpointer: Marker2D
var direction
signal power
@onready var explosion_sprite_2d: AnimatedSprite2D = $ExplosionSprite2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	animated_sprite_2d = $AnimatedSprite2D
	max_frame = animated_sprite_2d.frame
	fpointer = $FrontalPointer
	hide()


func _process(_delta: float) -> void:
	if Input.is_action_pressed("turn_right"):
		# play next animation frame
		if can_rotate:
			var curr_frame = animated_sprite_2d.frame
			if curr_frame == max_frame:
				animated_sprite_2d.frame = 0
				fpointer.position = pointer_arr[0]
			else:
				animated_sprite_2d.frame += 1
				fpointer.position = pointer_arr[curr_frame+1]
			can_rotate = false
			$RotationTimer.start()

	elif Input.is_action_pressed("turn_left"):
		# play previous animation frame
		if can_rotate:
			var curr_frame = animated_sprite_2d.frame
			if curr_frame == 0:
				animated_sprite_2d.frame = 15
				fpointer.position = pointer_arr[15]
			else:
				animated_sprite_2d.frame -= 1
				fpointer.position = pointer_arr[curr_frame-1]
			can_rotate = false
			$RotationTimer.start()

	if Input.is_action_just_pressed("shoot"):
		if fpointer.get_child_count() < 2:
			const MISSILE = preload("res://scenes/missile.tscn")
			var new_missile = MISSILE.instantiate()
			new_missile.direction = fpointer.global_position - global_position
			fpointer.add_child(new_missile)

	if Input.is_action_just_pressed("power"):
		if can_power:
			power.emit()
			velocity = Vector2.ZERO
			can_power = false
			$PowerTimer.start()


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("go_forward"):
		direction = fpointer.global_position - global_position
		velocity += direction * acceleration * delta
		velocity = velocity.limit_length(MAX_SPEED)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, acceleration * delta)
	move_and_slide()


func _on_rotation_timer_timeout() -> void:
	can_rotate = true

func _on_power_timer_timeout() -> void:
	can_power = true


func start(pos: Vector2) -> void:
	position = pos
	# getting max frame and setting it to 0
	animated_sprite_2d.frame = 100
	max_frame = animated_sprite_2d.frame
	animated_sprite_2d.frame = 0
	# building FrontalPointer array and setting to 0
	pointer_arr = frontal_arr_constructor()
	fpointer.position = pointer_arr[0]
	show()


func frontal_arr_constructor() -> Array[Vector2]:
	return [Vector2(0, -4.0),
			Vector2(2.0, -3.5),
			Vector2(3.0, -3.0),
			Vector2(4.0, -2.5),
			Vector2(4.5, 0),
			Vector2(4.5, 2.5),
			Vector2(4.0, 3.0),
			Vector2(3.5, 4.0),
			Vector2(0, 4.0),
			Vector2(-2.0, 3.5),
			Vector2(-3.0, 3.5),
			Vector2(-4.0, 4.0),
			Vector2(-4.5, 0),
			Vector2(-4.5, -2.0),
			Vector2(-4.0, -3.0),
			Vector2(-3.0, -4.0)
			]


func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout


func explode() -> void:
	animated_sprite_2d.hide()
	explosion_sprite_2d.show()
	explosion_sprite_2d.play()
	$ExplosionTimer.start()
	$CollisionShape2D.set_deferred("disabled", true)
	# TODO: preciso fazer o player parar de atirar quando explode (ele só tá invisível)

func _on_explosion_timer_timeout() -> void:
	explosion_sprite_2d.hide()
