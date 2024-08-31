extends Node

@onready var tierra :Node = $Tierra 
@onready var Admosfera: Node = $Tierra/Admosfera
@onready var sun : Node = $"../Entorno/Sol/Sun_Position"
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#Mandar la posicion del sol a la tierra
	tierra.get_active_material(0).set_shader_parameter("Objeto", sun.global_position)
	Admosfera.get_active_material(0).set_shader_parameter("Objeto", sun.global_position)
