extends Control

@onready var selector:OptionButton = $Contenedor/Contenedor/ajustes/Select_data
@onready var organizar = $Contenedor/Contenedor/ajustes/Organizar
@onready var ok = $Contenedor/Contenedor/ajustes/Ok
@onready var ver_datos = $Contenedor/Contenedor/visualizar/ver_datos
var labelseting = preload("res://debrisTrack_v1/Extras/label_set_font2.tres")
var Main = load("res://debrisTrack_v1/Escenas/Main.tscn") #main

#-------------------------------Importar script-----------------------------------------------------
	# esto da acceso a las funciones para modificar los .csv
var CSV = preload("res://debrisTrack_v1/Scripts/CSV_Ctrl.gd").new()
	# esto da acceso a las funciones fisicas para calcular los Datos de los .Fits
var Math = preload("res://debrisTrack_v1/Scripts/Math.gd").new()

#-----------------------------------Declarar variables----------------------------------------------
var Url : String = "user://"
var archivos: Array = DirAccess.get_files_at(Url)
const  encavezado : Array = ["Id", "Nombre", "masa", "posicion", "altura", "asce recta i", "asce recta f",
"Declin i", "Declin f", "Vel angular", "Vel Tangencial", "Fecha", "Fecha Juliana", "Tiempo UTC"]

@export var SelectData_Icon = preload("res://debrisTrack_v1/HUD/HUD Icon/import.png")

func _ready():
	opsiones()

func _process(_delta):
	if selector.get_selected_id() == 0:
		ok.disabled = true
		organizar.disabled = true
	else:
		ok.disabled = false
		organizar.disabled = false

func  opsiones():
	for i in archivos.size():
		var item = archivos[i]
		selector.add_item(item, i+1)
		selector.set_item_icon(i+1, SelectData_Icon)
	selector.select(0)

func _on_ok_pressed():
	CSV.setting(Url,encavezado, selector.get_item_text(selector.get_selected_id()))
	var lista:Array = CSV._leer()
	nodeCriate(lista)


func _on_organizar_pressed():
	var Datos:Array = optenerDatos()
	var datosOrganizados:Array = organizarDatos(Datos)
	nodeCriate(datosOrganizados)
	
func _on_guardar_pressed():
	var Datos:Array = optenerDatos()
	CSV._Re_escribir(Datos)
	print_rich("[color=green][b]¡Los datos se guardaron con exito![/b][/color]")

func _on_volver_pressed():
	get_tree().change_scene_to_packed(Main)

func nodeCriate(datos:Array, ExpandText : bool = false):
	for i in ver_datos.get_children().size():
		ver_datos.get_children()[i].queue_free()
			
	for i in datos.size():
		#crear nodos
		var fila = HBoxContainer.new()
		ver_datos.add_child(fila)
		for a in datos[i].size():
			var line = LineEdit.new()
			if i == 0: #i controlalas filas
				line.editable = false
			if a == 0: #a controla las columnas
				line.editable = false
			line.expand_to_text_length = ExpandText
			line.text = datos[i][a]
			fila.add_child(line)
		
func optenerDatos() -> Array:
	var getData : Array = ver_datos.get_children()
	#print(getData[1].get_children(), " array de nodos")
	var datos: Array = []
	
	for i in getData.size():
		var agregar: Array = []
		for a in getData[i].get_children().size():
			var x = getData[i].get_children()[a]
			agregar.append(x.text)

		datos.append(agregar)
	return datos

func sort_ascending(a, b):
	if a[-2] < b[-2]:
		return true
	return false
	
func organizarDatos(lista:Array)->Array:
	var titulo = lista[0]
	lista.remove_at(0)
	lista.sort_custom(sort_ascending)
	lista.insert(0, titulo)
	return lista
	
