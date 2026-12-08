extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(Restart)
	pass # Replace with function body.

func Restart():
	get_tree().reload_current_scene()