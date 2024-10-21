extends RigidBody3D

@export var nombre : String = "ISS"
@export var Debri = true
@export var CuerpoMenor : bool = false


@export var SpriteDebris = preload("res://debrisTrack_v1/HUD/GrapicsIcon/meteor_detailedLarge.png") #sprite de meteorito grane
@export var SpriteMenorDebris = preload("res://debrisTrack_v1/HUD/GrapicsIcon/meteor_detailedSmall.png") #Sprite de meteorito pequeño
@export var SpriteSatelite = preload("res://debrisTrack_v1/HUD/GrapicsIcon/satellite_C.png") #Sprite de satelite normal
@export var SpriteStationSpace = preload("res://debrisTrack_v1/HUD/GrapicsIcon/station_C.png") #Sprite de estacion espacial

@export var IconColor : Color = Color(1,1,1)

#llamada a nodos
@onready var Sprite  = $Sprite3D

var ID #identificardor del debris
var Masa = 20
var VelocidadLineal = Vector3.ZERO
var Tipo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#definir informacion antes de iniciar la cimulacion
	#elif.linear_velocity = VelocidadLineal
	mass = Masa
	if Debri:
		Sprite.texture = SpriteDebris
		if CuerpoMenor:
			Sprite.texture = SpriteMenorDebris
		Tipo = "Debri"
	else:
		Sprite.texture = SpriteStationSpace
		if CuerpoMenor:
			Sprite.texture = SpriteSatelite
		Tipo = "Satelite"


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
func CHANGE_DATA() ->void:
	pass

#funcion para destruir el cuerpo
func Destroy():
	print_rich( "El nodo ","[color=red][b]", nombre,"[/b][/color]", " a sido eliminado")
	queue_free()
