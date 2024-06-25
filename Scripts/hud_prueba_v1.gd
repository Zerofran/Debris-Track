extends Control

@onready var input: Node = $VBoxContainer/LineEdit
@onready var input2: Node = $VBoxContainer/LineEdit2
@onready var label: Node = $debug
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	label.text = input.text + "\n" + input2.text
