extends RigidBody3D

@export var nombre : String = "ISS"
@export var Debri = true
@export var CuerpoMenor : bool = false

var ID #identificardor del debris
var Masa = 20
var VelocidadLineal = Vector3.ZERO
var Tipo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#definir parametros del nodo
	mass = Masa
	set_name(nombre)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	var forceGravity = Math.GravityNewton(Masa, 100000, global_position, Vector3.ZERO)
	
	self.constant_force = forceGravity * 10e5
	
	print(constant_force)
	


#funcion que sirve para opteener datos dese otro script en otra escena
func GET_DATA()-> Dictionary:
	var DataObject : Dictionary = {
		"nombre" : nombre,
		"ID" : ID,
		"tipo": Tipo,
		"masa" :Masa,
		"position" : position,
		"VelocidadLineal" : VelocidadLineal,
	}
	return DataObject

#funcion que sirbe para cargar datos desde otro script
func CHANGE_DATA(Data:Array) ->void:
	pass

#funcion para destruir el cuerpo
func Destroy():
	print_rich( "El nodo ","[color=red][b]", nombre,"[/b][/color]", " a sido eliminado")
	queue_free()
