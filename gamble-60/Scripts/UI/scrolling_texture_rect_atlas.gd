extends TextureRect

@export var tile_scale: float = 2.0


func _ready() -> void:
	if texture is AtlasTexture:
		var cropped: Image = texture.get_image()
		if cropped:
			var new_w: int = maxi(1, cropped.get_width() * tile_scale)
			var new_h: int = maxi(1, cropped.get_height() * tile_scale)
			cropped.resize(new_w, new_h, Image.INTERPOLATE_NEAREST)
			texture = ImageTexture.create_from_image(cropped)
