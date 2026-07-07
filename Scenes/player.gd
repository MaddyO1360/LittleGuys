extends CharacterBody2D


const SPEED = 300.0



func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#the direction order of the arguments matters because Godot expects it being negativex, posx, negy (up), posy
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	velocity = direction * SPEED
	move_and_slide()
