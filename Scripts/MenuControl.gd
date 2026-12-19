extends Control
@export var LabelHighPoints:Label
@export var ButtonPlay:Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var PointsHigh = Save.Load(); LabelHighPoints.text = str(PointsHigh);
	ButtonPlay.pressed.connect(_On_play_Button)
	pass # Replace with function body.



func _On_play_Button():
	get_tree().change_scene_to_file("res://nodePrincipal.tscn")