extends RigidBody2D
@export var AreaChave:Area2D
@export var AreaPlayer:Area2D
@export var _Sprite_opened:Sprite2D
@export var _Sprite_Closed:Sprite2D
@export var _ForNextPhase:int
@export var quantidadedeChaves:int = 1
@export var GuiFase:CanvasLayer
@export var GuiVictory:CanvasLayer
var Closed =true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AreaChave.body_entered.connect(_Body_Enter_)
	AreaPlayer.body_entered.connect(_Body_Enter_Player)
	
	pass # Replace with function body.
func _Body_Enter_(body):
	if body.is_in_group("Chave"):
		add_collision_exception_with(body)
		body.queue_free()
		quantidadedeChaves-=1
func _Body_Enter_Player(body):
	if body.is_in_group("Player"):
		add_collision_exception_with(body)
		if not Closed:
			GuiFase.visible=false
			GuiVictory.visible=true
			GuiVictory.NextFase=_ForNextPhase
			get_tree().paused=true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if quantidadedeChaves<=0 and Closed:
		var player = get_tree().get_first_node_in_group("Player")
		add_collision_exception_with(player)
		_Sprite_opened.visible=true
		_Sprite_Closed.visible=false
		Closed=false
	
	pass
