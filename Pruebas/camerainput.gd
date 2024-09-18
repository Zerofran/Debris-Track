extends Control

@export var camera_index: int = 0  # Índice de la cámara a usar

var camera_feed: CameraFeed
var texture_rect: TextureRect
var camera_texture: ImageTexture
var camera_image: Image

func _ready():
	# Configura el feed de la cámara
	camera_feed = CameraFeed.new()
	camera_feed.set_active(true)

	# Configura el TextureRect
	texture_rect = $TextureRect
	camera_texture = ImageTexture.new()
	texture_rect.texture = camera_feed.get_reference_count()

	# Configura el Image
	camera_image = Image.new()

func _process(delta):
	if camera_feed.is_active():
		var data_type = camera_feed.get_datatype()
		print(data_type)
