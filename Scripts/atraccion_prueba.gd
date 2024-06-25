extends Node3D

@onready var debris1 : Node = $debris_1
@onready var debris2 : Node = $debris_2
@onready var camara : Node = $Camera3D
# Called when the node enters the scene tree for the first time.
func _ready():
	#al aumentar la masa aumeta la inercia por lo que tenderan a moverse en sentidos diferentes
	debris1.mass = 40000
	debris2.mass = 50000

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	var _force = Global.GravityNewton(debris1.mass, debris2.mass, debris1.global_position, debris2.global_position, 1e6)
	debris1.constant_force = _force
	debris2.constant_force = -_force
	camara.look_at(debris2.global_position, Vector3.UP, false)
	#print("los fotogramas por segundo son [", Engine.get_frames_per_second(), "] exactamente")
	#print(_delta," este es el delta time" )
	Global.setSimulationSpeed(20)
	#print($Control/Label.text)
	
		
	
	"""if $Control/Label.text == "0 : 0 : 20 h":
		print("0 : 0 : 20 h  tiempo de captura de datos, ", Engine.time_scale)
		print(debris1.global_position, " esta es la posicion del debris 1")
		print(debris2.global_position, " esta es la posicion del debris 2")
	if $Control/Label.text == "0 : 0 : 50 h":
		print("0 : 0 : 50 h  tiempo de captura de datos, ", Engine.time_scale)
		print(debris1.global_position, " esta es la posicion del debris 1")
		print(debris2.global_position, " esta es la posicion del debris 2")
	if $Control/Label.text == "0 : 1 : 30 h":
		print("0 : 1 : 30 h  tiempo de captura de datos, ", Engine.time_scale)
		print(debris1.global_position, " esta es la posicion del debris 1")
		print(debris2.global_position, " esta es la posicion del debris 2")"""
	

