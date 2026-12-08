extends CanvasLayer
@export var PauseButton:TextureButton
@export var RestartButton:TextureButton
@export var XMenuPaused:TextureButton
@export var MenuPaused:TextureRect
@export var FaseAtual:Node2D
@export var LevelLabel:Label
@export var SecondsLabel:Label
var Seconds:float
var Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Player = get_tree().get_first_node_in_group("Player")
	Updaste_Level_Label(FaseAtual.FaseID)
	Seconds = FaseAtual.Tempo
	XMenuPaused.pressed.connect(_On_Pause_And_XButton_Game)
	PauseButton.pressed.connect(_On_Pause_And_XButton_Game)
	RestartButton.pressed.connect(_On_Restart_Button_Game)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Seconds -=delta
	Update_Label_Seconds(Seconds)
	pass
func Update_Label_Seconds(New_Seconds:float)->void:
	var _Seconds = int(New_Seconds)
	if _Seconds<=0:
		_Seconds = null 
		_Seconds = "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
		Player.death=true
	SecondsLabel.text = str("S:",_Seconds)
func Updaste_Level_Label(Level):
	LevelLabel.text = str("Fase ", Level, "/11")
func _On_Pause_And_XButton_Game():
	if MenuPaused.visible==false and get_tree().paused==false:
		MenuPaused.visible=true
		get_tree().paused =true
	elif MenuPaused.visible==true and get_tree().paused==true:
		MenuPaused.visible=false
		get_tree().paused =false
func _On_Restart_Button_Game():
	get_tree().reload_current_scene()
