extends Node

@onready var tierra :MeshInstance3D = $Space/Tierra
@onready var Admosfera: MeshInstance3D = $Space/Tierra/Admosfera
@onready var sol : Node3D = $"../Entorno/Sol/Sun_Position"
# Called when the node enters the scene tree for the first time.
func _ready():
	
	var UTC_Time = Time.get_time_dict_from_system(true)
	var date = Time.get_datetime_dict_from_system(true)
	var test = Time.get_unix_time_from_datetime_dict(UTC_Time)
	#print(test, " segundos directos") 
	#print(UTC_Time["hour"] * 3600 + UTC_Time["minute"] * 60 + UTC_Time["second"],  " segundos calculados")	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#Mandar la posicion del sol a la tierra
	tierra.get_active_material(0).set_shader_parameter("Objeto", sol.global_position)
	Admosfera.get_active_material(0).set_shader_parameter("Objeto", sol.global_position)
	
	
	#tierra.rotate_y(angle_Rad)
