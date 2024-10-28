extends Control

#llamado de nodos simples
@onready var Date : Label = $TopBar/VBoxContainer/TopContainer/BarraSuperior/VBoxContainer/HBoxContainer/Date/ActualDate
@onready var SimulationDAte : Label = $TopBar/VBoxContainer/TopContainer/BarraSuperior/VBoxContainer/HBoxContainer/Date/SimulationDate
@onready var menu : Node = $"../Camera_Control"

#llamado de nodos de inspeccion de las zonas de instancias
@onready var InstanceEnviroment_Debris : Node3D = $"../InstanceEnviroment/DebrisInstance" #aqui se instanciaran los debris
@onready var InstanceEnviroment_Satelites : Node3D = $"../InstanceEnviroment/SatelitesInstance" #aqui se instanciaran los satelites
@onready var InstanceEnviromen : Node3D = $"../InstanceEnviroment"


#llamado de nodos de inspeccion
@onready var Inspect1 = $SystemDebrisMenu/SplitContainer/VSplitPrincipal/VSplitLeftContainer/Inspect1_L_Up

#variables de la top bar
var DiaSemana : Array = ["Domingo","Lunes", "Martes", "Miercoles", "Jueves", "Viernes", "Sabado"]
var AmPm : String
var menuVisiviliti : bool = true
var internetConeccion: bool = false

#variables de carga de datos en el boton de opsiones
var Url : String = "user://"
var archivos: Array = DirAccess.get_files_at(Url)
@export var SelectData_Icon = preload("res://debrisTrack_v1/HUD/HUD Icon/import.png")
@onready var selector : OptionButton = $TopBar/VBoxContainer/TopContainer/BarraSuperior/VBoxContainer/HBoxContainer/LoadData/SelectData
@onready var OK : Button = $TopBar/VBoxContainer/TopContainer/BarraSuperior/VBoxContainer/HBoxContainer/LoadData/OK

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionCentered.visible = true
	
	if $TopBar.visible:
		$SystemDebrisMenu.visible = false
		menuVisiviliti = false
	else:
		$SystemDebrisMenu.visible = true
		menuVisiviliti = true
		pass
	menu.menu = menuVisiviliti
#mostrando las ociones disponibles
	opsiones()

func _process(delta: float) -> void:
#region Fecha y Hora

	var DictionariDate = Time.get_date_dict_from_system() 
	var hora = Time.get_datetime_dict_from_system()
	if (hora["hour"] - 12) < 0:
		AmPm = " am"
	else:
		AmPm = " pm"
		
	Date.text =  DiaSemana[DictionariDate["weekday"]] + " " + str(DictionariDate["day"]) + "/" + str(DictionariDate["month"]) + "/" + str(DictionariDate["year"])
	Date.text = Date.text + " " + str(abs(hora["hour"] - 12)) + ":" + str(hora["minute"]) + ":" + str(hora["second"]) + AmPm
	
#endregion
	#mostrar u ocultar el menu
	if Input.is_action_just_pressed("Menu"):
		SistemDebrisMenuVisible()

#si hay coneccion a internet me retorna la posicion de la iss
	if internetConeccion:
		Get_PositionISS()
	
	if selector.get_selected_id() == 0:
		OK.disabled = true
	else:
		OK.disabled = false

func  opsiones():
	for i in archivos.size():
		var item = archivos[i]
		selector.add_item(item, i+1)
		selector.set_item_icon(i+1, SelectData_Icon)
	selector.select(0)
	
func Get_PositionISS():
	# Create an HTTP request node and connect its completion signal.
	var URL = "https://api.wheretheiss.at/v1/satellites/25544"
	var http_request = $HTTPRequest
	http_request.request_completed.connect(self._http_request_completed)

	# Perform a GET request. The URL below returns JSON as of writing.
	var error = http_request.request(URL)
	if error != OK:
		push_error("An error occurred in the HTTP request.")
	# Perform a POST request. The URL below returns JSON as of writing.
	# Note: Don't make simultaneous requests using a single HTTPRequest node.
	# The snippet below is provided for reference only.
	var body = JSON.new().stringify({"name": "Godette"})
	error = http_request.request(URL, [], HTTPClient.METHOD_POST, body)
	if error != OK:
		push_error("An error occurred in the HTTP request.")
# Called when the HTTP request is completed.

func _http_request_completed(result, response_code, headers, body):
	$HTTPRequest.cancel_request()
	var output = body.get_string_from_utf8()
	var JsonResult : JSON = JSON.new()
	JsonResult.parse(output)
	var response = JsonResult.get_data()

func SistemDebrisMenuVisible():
		menuVisiviliti = !menuVisiviliti
		menu.menu = menuVisiviliti
		$SystemDebrisMenu.visible = menuVisiviliti
		$TopBar.visible = !menuVisiviliti
	
func _on_timer_timeout() -> void:
	pass

func _on_internet_swhitch_toggled(toggled_on: bool) -> void:
	pass

func _on_ok_pressed() -> void:
	CSV.setting(Url, CSV.encavezado, selector.get_item_text(selector.get_selected_id()))
	var lista : Array = CSV._leer()
	InstanceEnviroment_Debris.DebrisInstance = CSV.filtroPorTipo(lista)
	InstanceEnviroment_Satelites.SateliteInstance = CSV.filtroPorTipo(lista, false)
