extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
func _ready() -> void:
	print("A")

func _on_body_entered(body: Node2D) -> void:	
	game_manager.add_point()
	animation_player.play("pick_up")
	Global.Score+=1;
	queue_free()
