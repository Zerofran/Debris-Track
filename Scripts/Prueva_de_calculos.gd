extends Node2D

var vector1: Vector3 = Vector3.ZERO
var vector2: Vector3 = Vector3.ZERO
var Resultado: Vector3 = Vector3.ZERO
# Called when the node enters the scene tree for the first time.
func _ready():
	vector1 = Vector3(1,2,6)
	vector2 = Vector3(4,5,-2)
	Resultado = vector1 - vector2
	print("El resultado de la operacion resta es " + str(Resultado))
	Resultado = vector1 + vector2
	print("El resultado de la operacion suma es " + str(Resultado))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
