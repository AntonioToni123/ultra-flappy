extends CharacterBody2D

@export var CAmera:Camera2D
@export var _AnimatedSprite2D:AnimatedSprite2D
@export var _Area2D:Area2D
@export var CooldownJump:float = 0.2
@export var MasterDadNode:Node2D
var death:bool = false
const JUMP_VELOCITY = -250.0
var CanJump:bool = true
var _Timer:float = 0.0
@onready var SoundJump:AudioStreamPlayer2D = $Jump
@onready var Defeat:AudioStreamPlayer2D = $Defeat
var Jump:bool
func _ready() -> void:
	_Area2D.area_entered.connect(_Area_Entered)
	_Area2D.area_exited.connect(_Area_Exited)
func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		Jump=true
		_AnimatedSprite2D.play("default2")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if not death: 
		if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up") or Jump:
			if CanJump:
				global_rotation_degrees=-10
				Jump=false
				velocity.y = JUMP_VELOCITY
				SoundJump.play()
		if  velocity.y>0:
			global_rotation_degrees=move_toward(global_rotation_degrees,60,240*delta)
	move_and_slide()

func _process(delta: float) -> void:
		

	if not CanJump:
		_Timer+=delta
		if _Timer >= CooldownJump:
			_Timer=0
			CanJump=true
			
	if Jump:
		await get_tree().create_timer(2.0).timeout
		_AnimatedSprite2D.play("default")
func _Area_Exited(Area:Area2D):
	if Area.is_in_group("RecompensesAreas"):
		print("Indentificou")
		if MasterDadNode!=null:
			MasterDadNode.AddPoints(1)
		else:
			print("MAster==null")
func _Area_Entered(Area:Area2D):
	if Area.is_in_group("DamageAreas"):
		Deadth()		
func Deadth():
	death=true
	CAmera.shake(20.0,0.23)
	Defeat.play()
	z_index=-1
	await get_tree().create_timer(3.0).timeout
