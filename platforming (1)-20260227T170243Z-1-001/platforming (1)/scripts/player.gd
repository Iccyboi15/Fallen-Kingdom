extends CharacterBody2D


var SPEED = 50.0
var JUMP_VELOCITY = -150.0
@onready var animated_sprite = $AnimatedSprite2D
@onready var jump: AudioStreamPlayer2D = $jump
@onready var game_manager: Node = %GameManager



func _ready() -> void:
	goToDeathPosition()
	
func goToDeathPosition() -> void:
		global_position = Global.player_deathPos
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	
		
	
	Global.Ttimer+=1;
	SPEED = 150.0
	JUMP_VELOCITY = -300.0;
	if Input.is_action_pressed("r"):
		get_tree().reload_current_scene()
		
		
	if Input.is_action_pressed("shift"):
		SPEED *= 1.6
 				
	 
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump.play() 
		 
		
 		
	#Gets input direction (-1, 0, 1)
	var direction = Input.get_axis("move_left", "move_right")
	#Flip the Sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	#Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
			 
	else:
		animated_sprite.play("jump")
	#Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
