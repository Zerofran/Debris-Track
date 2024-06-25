extends Node3D


var timescale : bool

# Called when the node enters the scene tree for the first time.
func _ready():
	#print_tree()
	#print_tree_pretty()
	#prints()
	#print_rich("[color=green][b]Hello world![/b][/color]")   
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	Global.setSimulationSpeed(1)
