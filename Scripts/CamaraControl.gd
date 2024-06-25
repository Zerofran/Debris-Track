extends Node3D

@export var sencivilidad : int = 5
var camara : bool = true
@onready var Camara3d: Node = $Camera3D
@export var Aceleracio : int = 15
var Area_Enter = false

func _ready():
	pass
	
func _input(event):
	#if camara == true:
		#Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	#else:
		#Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
	if Input.is_action_pressed("Maus_left") and Area_Enter == true:
		if event is InputEventMouseMotion:
			if camara == true:
				rotation.x -= event.relative.y /1000 * sencivilidad
				rotation.y -= event.relative.x /1000 * sencivilidad
				rotation.x = clamp(rotation.x, deg_to_rad(-60),deg_to_rad(60))
			
			
func _process(_delta):
	
	rotation_degrees.y = lerp(rotation_degrees.y, rad_to_deg(rotation.y), _delta * Aceleracio)
	rotation_degrees.x = lerp(rotation_degrees.x, rad_to_deg(rotation.x), _delta * Aceleracio)
	
	if Input.is_action_pressed("Zoom+"):
		Camara3d.position.z -= 3
	elif Input.is_action_pressed("Zoom-"):
		Camara3d.position.z += 3
	if  Input.is_action_just_pressed("M"):
		camara = !camara
		print(camara)
		
