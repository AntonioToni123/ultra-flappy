extends Node2D

@export var LabelPoints:Label
var Points:int
var Dificulty:int
var NextDificulty:int = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	UpdateLabel(0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Points>=NextDificulty:
		NextDificulty+=10
		Dificulty+=1
	pass
func AddPoints(NewPoints:int):
	Points+=NewPoints
	UpdateLabel(Points)
func UpdateLabel(NewPoint:int):
	LabelPoints.text = str(NewPoint)
