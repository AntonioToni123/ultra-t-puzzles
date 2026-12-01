extends TextureRect

@onready var button:Button = $Button
@onready var LabelFormaMorte:Label = $LabelFormaMorte
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.pressed.connect(_On_Button_Reset)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _On_Button_Reset() -> void:
	get_tree().reload_current_scene()
func MostrarLabel(ComoMorreu:String) ->void:
	LabelFormaMorte.text=ComoMorreu