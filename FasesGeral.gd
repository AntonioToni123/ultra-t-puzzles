extends Node
@export var Tempo:float
@export var ListadeFases:Array[String]=["res://Fase1.tscn","res://Fase2.tscn","res://Fase3.tscn"]
@export var FaseID:int
var Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func MudardeFase(NextLevel:int)->void:
	NextLevel -=1
	if ListadeFases[NextLevel]!=null:
		get_tree().paused=false
		get_tree().change_scene_to_file(ListadeFases[NextLevel])