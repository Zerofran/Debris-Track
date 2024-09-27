extends RigidBody3D

@export var nombre = "ISS"
var ID = "00311Kali"
var masa = 500
var unidades = "Sistema internacional"
var velocidadAngular = 3000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Math.GravityNewton(masa, Math.tierraMasa, position, Vector3.ZERO)


func GET_DATA()-> Dictionary:
	var DataObject : Dictionary = {
		"nombre" : nombre,
		"ID" : ID,
		"tipo": "Debri",
		"masa" : masa,
		"position" : position,
		"velocidadAngular" : velocidadAngular,
		"unidades" : unidades
	}
	return DataObject
