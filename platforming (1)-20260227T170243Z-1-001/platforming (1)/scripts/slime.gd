extends Node2D
const SPEED = 60
var direction = 1
@onready var ray_cast_right = $RayCastRight
@onready var ray_cast_left = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding():
		var collider = ray_cast_right.get_collider()
		if collider.name != "Player":
			direction = -1
	if ray_cast_left.is_colliding():
		var collider = ray_cast_left.get_collider()
		if collider.name != "Player":
			direction = 1
	if direction == 1:
		animated_sprite.flip_h = false
	else:
		animated_sprite.flip_h = true
	position.x += direction * SPEED * delta
