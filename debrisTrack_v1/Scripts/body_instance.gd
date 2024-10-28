extends RigidBody3D

@export var nombre : String = "ISS"
@export var Debri = true
@export var CuerpoMenor : bool = false

var ID = 1 #identificardor del debris
var Masa = 20
var VelocidadLineal = Vector3.ZERO
var Tipo = ""

var Alert : bool = false

#variable de instancia de el nodo que se vera en camara
var Body_Visual : PackedScene = preload("res://debrisTrack_v1/Escenas/body_visual.tscn")
var Instace : Node3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Instace = Body_Visual.instantiate()
	get_parent().add_child.call_deferred(Instace)
	Instace.set_name(nombre)
	#definir parametros del nodo
	mass = Masa
	set_name(nombre)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Alert:
		Instace.IconColor = Color("red")
	
	
	#var forceGravity = Math.GravityNewton(Masa, Math.tierraMasa, global_position, Vector3.ZERO)
	#self.constant_force = forceGravity * 10e5
	Instace.position = self.position/2

#funcion que sirve para opteener datos desde otro script en otra escena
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

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("PhysicsBody"):
		Alert = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("PhysicsBody"):
		Alert = false
		
