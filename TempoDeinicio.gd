extends RigidBody2D

@export var Intervalo_de_Inicio:float=0.0
@export var Intervalo_de_Ativo_Inativo:=10.0
@export var ComecaAtivo:bool = false
@export var _Area2D:Area2D
@export var _AnimatedSprite2D:AnimatedSprite2D
var Ativo = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_Area2D.body_entered.connect(Enter_Body_)
	await get_tree().create_timer(Intervalo_de_Inicio).timeout
	if ComecaAtivo:
		Ativo=true
	while true:
		Ativar_Desativar()
		await get_tree().create_timer(Intervalo_de_Ativo_Inativo).timeout
	
	pass # Replace with function body.


func Ativar_Desativar():
	if Ativo:
		Ativo=false
		_AnimatedSprite2D.play("Ativar")
	else:
		Ativo=true
		_AnimatedSprite2D.play("Desativar")
func Enter_Body_(body):
	if body.is_in_group("Player"):
		if Ativo:
			body.death=true
