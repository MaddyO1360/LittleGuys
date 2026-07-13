extends Node2D
var little_guy = preload("res://Scenes/blueGuy.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawner():
	var new_little_guy = little_guy.instantiate()
	new_little_guy.position = Vector2(528, 350)
	add_child(new_little_guy)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	pass

func _on_button_button_down() -> void:
	spawner() # Replace with function body.
