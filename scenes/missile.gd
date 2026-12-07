extends Area2D

const SPEED = 100
const RANGE = 120
var travelled_distance = 0
var direction: Vector2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += direction.normalized() * SPEED * delta

	travelled_distance += SPEED * delta
	if travelled_distance > RANGE:
		queue_free()
