extends NinePatchRect
var clickable = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if clickable == true:
		get_tree().change_scene_to_file("res://heart.tscn")


func _on_mouse_entered() -> void:
	clickable = true
	


func _on_mouse_exited() -> void:
	pass # Replace with function body.
