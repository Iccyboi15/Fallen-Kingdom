extends StaticBody2D

var used = false
# Called when the node enters the scene tree for the first time.
@export var coin_scene: PackedScene





func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)
	print("D0000")
	
func _on_body_entered(body) -> void:
	if used:
		return
		
	if body is CharacterBody2D:
		used = true
		spawn_coin()
		 

func spawn_coin() -> void:
	
	if(coin_scene != null):
	
		var coin = coin_scene.instantiate()
	
		get_parent().add_child(coin)
		print("COIN");
		
		##coin.global_position = global_position + Vector2(0,-16)
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
