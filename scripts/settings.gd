extends Control

func _ready() -> void:
	$MarginContainer/VBoxContainer/Volume.value = Globals.volume
	$MarginContainer/VBoxContainer/Mute.button_pressed = Globals.muted
	$MarginContainer/VBoxContainer/OptionButton.selected = Globals.screen_mode
func _on_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(0, value)
	$AudioStreamPlayer.play()
	Globals.volume = $MarginContainer/VBoxContainer/Volume.value
	
func _on_mute_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(0, toggled_on)
	
	Globals.muted = $MarginContainer/VBoxContainer/Mute.button_pressed

func _on_home_pressed() -> void:
	get_tree().change_scene_to_file(Globals.last_scene)
	


func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
			Globals.screen_mode = index
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			Globals.screen_mode = index
