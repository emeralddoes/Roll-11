extends PanelContainer

var mouse_inside = false

func _input(event: InputEvent) -> void:
	if mouse_inside:
		show()
	elif not mouse_inside:
		hide()
	if visible and event is InputEventMouseMotion:
		global_position = get_global_mouse_position() + Vector2(20, 20)


func _on_item_1_mouse_entered() -> void:
	mouse_inside = true
	


func _on_item_1_mouse_exited() -> void:
	mouse_inside = false
