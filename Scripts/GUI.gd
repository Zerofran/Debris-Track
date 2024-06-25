extends Control

@onready var label = $Label
@onready var label2 = $Label2
@onready var reloj = $Timer
@onready var timeScale = $TimeScale
var segundero : int
var minutero : int
var hora : int

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Engine.get_frames_per_second() == 30:
		label2.modulate =  Color(0, 1, 0, 1)
	elif Engine.get_frames_per_second() <= 24:
		label2.modulate =  Color(1, 0, 0, 1)
	else:
		label2.modulate =  Color(1, 1, 1, 1)
	label2.text = str(Engine.get_frames_per_second()) + " fps"
	timeScale.text = "Time_scale = " + str(Engine.time_scale)
	label.text = str(hora) + " : " + str(minutero) + " : " + str(segundero) + " h"

func _on_timer_timeout():
	if segundero == 60:
		segundero = 0
		if minutero == 60:
			hora += 1
			minutero = 0
		else:
			minutero += 1
	else:
		segundero += 1
