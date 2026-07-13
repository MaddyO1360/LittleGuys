extends CharacterBody2D


const SPEED = 300.0
var is_attacking : bool = false 
@onready var attack_sound: AudioStreamPlayer2D = $attackSound

func attack():
	is_attacking = true
	attack_sound.play()

func _physics_process(_delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#the direction order of the arguments matters because Godot expects it being negativex, posx, negy (up), posy
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	if Input.is_action_just_pressed("attack"):
		attack()
	velocity = direction * SPEED
	move_and_slide()
