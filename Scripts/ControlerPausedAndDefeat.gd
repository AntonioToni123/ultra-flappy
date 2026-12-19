extends CanvasLayer
@export var Label_1_2_3_GO_1:Label
@export var Label_1_2_3_GO_2:Label
@export var LabelPaused:Label
@export var PauseButton:TextureButton
@export var ContinueButton:Button
@export var LabelDefeath:Label
@export var RestartButton:Button
@export var player:CharacterBody2D
@onready var PAuseGameSound:AudioStreamPlayer2D = $Pause
var CancelEveryone:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused=true
	await Count()
	get_tree().paused=false
	PauseButton.pressed.connect(ButtonPause)
	ContinueButton.pressed.connect(ButtonContinue)
	RestartButton.pressed.connect(ButtonRestart)
	PlayerDeath()
	
	pass # Replace with function body.


func PlayerDeath():
	while true:
		await get_tree().create_timer(1).timeout
		if player.death:
			CancelEveryone=true
			LabelDefeath.visible=true
			break



func Count():
	if CancelEveryone:return
	var i = 0
	Label_1_2_3_GO_1.visible=true
	Label_1_2_3_GO_2.visible=true
	Label_1_2_3_GO_1.text = str(1)
	Label_1_2_3_GO_2.text = str(1)

	while true:
		i+=1;
		var sound:AudioStreamPlayer2D = get_node(str(i))
		Label_1_2_3_GO_1.text = str(i)
		Label_1_2_3_GO_2.text = str(i)
		sound.play()
		if i>=3:
			await get_tree().create_timer(0.5).timeout
			Label_1_2_3_GO_1.visible=false
			Label_1_2_3_GO_2.visible=false
			break
		await get_tree().create_timer(0.5).timeout
func ButtonRestart():
	get_tree().reload_current_scene()
func ButtonPause():
	if CancelEveryone:return
	LabelPaused.visible=true
	PAuseGameSound.play()
	get_tree().paused=true
func ButtonContinue():
	if CancelEveryone:return
	LabelPaused.visible=false
	PAuseGameSound.play()
	await Count()
	get_tree().paused=false
