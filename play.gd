extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(PLay)
	pass # Replace with function body.


func PLay():
	get_tree().change_scene_to_file("res://Fase1.tscn")
