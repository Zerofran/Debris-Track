extends Node3D

#aqui se llaman a los nodos
@onready var InstanceEnviroment_Debris : Node3D = $InstanceEnviroment/DebrisInstance #aqui se instanciaran los debris
@onready var InstanceEnviroment_Satelites : Node3D = $InstanceEnviroment/SatelitesInstance #aqui se instanciaran los satelites

#variables exportadas
@export var InstanceAPi: JSON #optengo datos de una anica llamada mediante una api

#variables comunes

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	DebrisData()
	SateliteData()

func DebrisData():
	pass
func SateliteData():
	pass
