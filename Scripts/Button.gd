extends RigidBody2D
@onready var _Area2D :Area2D=$Area2D
@onready var _Animation:AnimatedSprite2D =$AnimatedSprite2D
@export var Kill=false

var Apertado:=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	freeze=true
	_Area2D.body_entered.connect(_On_Body_Entered)
	pass # Replace with function body.
func _On_Body_Entered(Body):
	if not Apertado and Body.is_in_group("Player") or Body.is_in_group("Blocomovivel"):
		if not Kill:	
			Apertado=true
		else:
			Body.death=true
		_Animation.play("Apertar")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
