extends RigidBody2D
var Player
var EmCima=false
var seguindo=false
@export var Area :Area2D
@onready var Esmagamento:Area2D=$Esmagamento
@onready var CollisionShape:CollisionShape2D= $CollisionShape2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:


	Area.body_entered.connect(Entered_Area_player)
	Area.body_exited.connect(Exited_Area_player)
	pass # Replace with function body.
func Entered_Area_player(Body:Node2D) ->void:
	print("Corpo ",Body.name, " | group", Body.get_groups())
	if Body.is_in_group("Player"):
		EmCima=true
		Player=Body
		print("AchouPlayer")
		
		
func Exited_Area_player(Body:Node2D) ->void:
	if Body.is_in_group("Player"):
		EmCima=false
		




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		if not seguindo and Player and EmCima and Player.ActionDown and not Player.carregando:
			seguindo=true
			Player.carregando=true
		if  Player and seguindo and Player.carregando:
			freeze =true
			CollisionShape.disabled =true
			global_position = Player.global_position - Vector2(0,33)
		if Player and not Player.carregando:
			
			seguindo=false
			if freeze:
				freeze=false
				if Player.directionn==1:
					apply_impulse(Vector2(300,-200))
				else:
					apply_impulse(Vector2(-300,-200))
			CollisionShape.disabled=false
		if not seguindo:
			Verificar_esmagamento(delta)
func Verificar_esmagamento(delta:float) ->void:
	var corpos = Esmagamento.get_overlapping_bodies()
	for corpo in corpos:
		if corpo.is_in_group("Player"):
			var direferenca_y = corpo.global_position.y - global_position.y
			if abs(direferenca_y)<31:
				
				print("Esmagado")
			else:
				var direcao = 1 if direferenca_y>0 else 1
				corpo.global_position.x += direcao *5*delta 
