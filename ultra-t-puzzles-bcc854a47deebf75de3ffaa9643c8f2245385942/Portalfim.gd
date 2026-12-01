extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_EnterBody_)
	pass # Replace with function body.
func _EnterBody_(body):
	if body.is_in_group("Player"):
		body.AreaOPuxando=self
		body.Puxado=true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
