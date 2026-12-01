extends CharacterBody2D

@onready var _AnimatedSprite2D:AnimatedSprite2D = $AnimatedSprite2D
var  SPEED = 300.0
var JUMP_VELOCITY = -400.0
var ActionDown=false
var carregando=false
var directionn
var death=false
@export var TextureDeath:TextureRect
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_pressed("ui_accept") and is_on_floor() or Input.is_action_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if carregando:
		SPEED = 200.0
	else:
		SPEED=300.0
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction and not death:

		directionn=direction
		if directionn==1:
			_AnimatedSprite2D.flip_h=false
		elif directionn==-1:
			_AnimatedSprite2D.flip_h=true
		velocity.x = direction * SPEED 
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
func _process(delta: float) -> void:
	if death: return
	if Input.is_action_pressed("ui_down") and is_on_floor():
		ActionDown=true
	else:
		ActionDown=false



	if carregando and Input.is_action_just_pressed("ui_down"):
		carregando=false
func Morrer(ComoMorreu:String):
	death=true;
	TextureDeath.visible=true
	TextureDeath.MostrarLabel(ComoMorreu)
