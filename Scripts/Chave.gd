extends RigidBody2D
var Player
@export var _Area2D:Area2D
@export var Follow_speed:float = 100.0
@export var speed:float = 100.0
var Seguir:=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("Chave")
	Player = get_tree().get_first_node_in_group("Player")
	_Area2D.body_entered.connect(_Body_Entered)
func _Body_Entered(body):
	if body.is_in_group("Player"):
		Seguir=true

func _physics_process(delta: float) -> void:
	if Seguir:
		add_collision_exception_with(Player)
		var direction = global_position.direction_to(Player.global_position)
		var velocidade_Maxima = 200.0
		var Velocidade = direction * velocidade_Maxima
		linear_velocity = linear_velocity.lerp(Velocidade, 10.0*delta)	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	pass
