extends Node3D

@export_category("variables que definen cualidades")
#------variables que definen cualidades------#
@export_enum("Meteorito", "Fragmento", "Estacion") var Object_Type : int
@export var Grande : bool = false
@export var IconColor : Color = Color("White")

@export_category("Agrandar escala para ver donde esta")
#------agrandar escala para ver donde esta------#
@export var FixedSize : bool = false

@export_category("variables que muestran el aspecto")
#------variables que muestran el aspecto------#
@export var DebrisRockIcon : Array[Texture]
@export var SteliteRockIcon : Array[Texture]
@export var StationSpace : CompressedTexture2D
@export var Desconosido : CompressedTexture2D

#------variables Internas------#


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
