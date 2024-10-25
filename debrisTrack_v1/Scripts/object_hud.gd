extends Control

@export var nombre : String = "ISS"
@export var Debri = true
@export var CuerpoMenor : bool = false

var ID #identificardor del debris

#llamada a nodos
@onready var labelName : Label = $BoxContainer/HBoxContainer/VBoxContainer/PrincipalContainer/HBoxContainer/VBoxContainer/Nombre

func _ready() -> void:
	labelName.text = nombre
	set_name(nombre)


func _process(delta: float) -> void:
	pass
