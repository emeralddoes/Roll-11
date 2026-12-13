extends CanvasLayer

@onready var big_win = $BigWin
var pos = Vector2(0,0)
var position_2 = 0
var opacity = 0.0
var showing = false
var fine = true
var end = false
func _process(delta: float) -> void:
	if showing:
		if opacity >= 0.3:
			fine = false
		if opacity < 0:
			end = true
		
		if fine:
			opacity += 0.15 * delta
			big_win.self_modulate = Color(1, 1, 1, opacity)
		elif not fine:
			opacity -= 0.1 * delta
			big_win.self_modulate = Color(1, 1, 1, opacity)
		big_win.texture.set_fill_from(pos)
		pos = Vector2(0, position_2)
		position_2 -= 0.2 * delta
		if end:
			showing = false
			pos = Vector2(0,0)
			position_2 = 0
			opacity = 0.0
			fine = true
			self.hide()
			end = false
		
		
			
