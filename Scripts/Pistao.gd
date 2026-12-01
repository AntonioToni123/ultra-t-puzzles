extends AnimatableBody2D
@export var _Botao: RigidBody2D
@export var _AnimationPlayer:AnimationPlayer 
var oi
# Called when the node enters the scene tree for the first time.
var jatocou=false
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _Botao and _Botao.Apertado and not jatocou:
		_AnimationPlayer.play("Empurrar")
		jatocou=true
	pass
