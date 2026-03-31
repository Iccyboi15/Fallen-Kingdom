extends Area2D
class_name Player
@onready var timer = $Timer
@onready var explosion: AudioStreamPlayer2D = $explosion

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.Score = 0
		body.get_node("CollisionShape2D").queue_free()
		Engine.time_scale = 0.5
		explosion.play()
		timer.start()
	

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	global_position = Global.player_deathPos
