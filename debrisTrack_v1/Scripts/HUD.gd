extends Control

@onready var Date : Label = $Top/VBoxContainer/TopContainer/BarraSuperior/HBoxContainer/ActualDate
var DiaSemana : Array = ["Domingo","Lunes", "Martes", "Miercoles", "Jueves", "Viernes", "Sabado"]
@onready var menu : Node = $"../Camera_Control"
var menuVisiviliti : bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Get_PositionISS()


func _process(delta: float) -> void:
	var DictionariDate = Time.get_date_dict_from_system()
	Date.text =  DiaSemana[DictionariDate["weekday"]] + " " + str(DictionariDate["day"]) + "/" + str(DictionariDate["month"]) + "/" + str(DictionariDate["year"]) 
	
	if Input.is_action_just_pressed("M"):
		menuVisiviliti = !menuVisiviliti
		menu.menu = menuVisiviliti
		$SystemDebris.visible = menuVisiviliti
		

func Get_PositionISS():
	# Create an HTTP request node and connect its completion signal.
	var URL = "https://celestrak.org/NORAD/elements/gp.php?CATNR=25544&FORMAT=JSON"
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
	# Will print the user agent string used by the HTTPRequest node (as recognized by httpbin.org).
	print(output)
	$SystemDebris/SplitContainer/VSplitPrincipal/RigthPanel/Label.text = str(output)
