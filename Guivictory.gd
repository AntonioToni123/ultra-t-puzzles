extends CanvasLayer
@export var ButtonNextLevel:TextureButton
@export var ListaDeFases:Array[PackedScene]
var CujoOndeVaiPraFase:int
var OndeQueresIr:int
var NextFase:int

func _ready() -> void:
	ButtonNextLevel.pressed.connect(_Click)
func _Click() -> void:
	FasesGeral.MudardeFase(NextFase)

