extends RigidBody2D
@onready var _Animation:AnimatedSprite2D =$AnimatedSprite2D
@onready var _Area2D :Area2D=$Area2D
var Estado = 0 # 0 = "Base, Espinho para fora portanto causa dano ja o 1, é o passivo so funciona como plataforma 
@export var Botao:RigidBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	freeze = true
	_Area2D.body_entered.connect(_On_Body_Entered)
	_Animation.animation_finished.connect(_Fim_Animation)
	if Botao==null:
		Botao = get_tree().get_first_node_in_group("Botao")	
		print("Conectado ao botão ")
	
	

	pass # Replace with function body.
func _On_Body_Entered(Body):
	if Body.is_in_group("Player") and Estado==0:
		Body.Morrer("Foi picadokkkkk")
func _Fim_Animation(St:String):
	if St=="Voltar":
		_Animation.pause()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Botao!=null and Botao.Apertado and Estado==0:
		Naomatar()	

	pass

func Naomatar():
	_Animation.play("Voltar")
	Estado=1
