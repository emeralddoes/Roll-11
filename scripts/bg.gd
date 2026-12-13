extends TextureRect

var pos = Vector2(0,0)
var position_2 = 0


func _process(delta: float) -> void:
	self.texture.set_fill_from(pos)
	pos = Vector2(0, position_2)
	position_2 -= 0.05 * delta

	
