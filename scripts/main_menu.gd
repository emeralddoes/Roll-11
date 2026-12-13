extends Node2D

@onready var fun_text = $FunText

func _on_texture_button_pressed() -> void:
	$Click.play()
	
	

func _ready() -> void:
		
	fun_text.text = possible_text.pick_random()
	var tween = get_tree().create_tween()
	tween.set_loops()

	tween.tween_property(fun_text, "scale", Vector2(1.2, 1.2), 0.5)
	tween.tween_property(fun_text, "scale", Vector2(1.1, 1.1), 0.5)

var possible_text = ["batteries not included!", "now with 60% more game!",
"trans rights!", "who up rolling their eleven?", "drink some water!", "tis sneancte doesnt cotnain tpyoos,",
"nyon",

]


func _on_click_finished() -> void:
	get_tree().change_scene_to_file("res://scenes/Level.tscn")


func _on_ready() -> void:
	Globals.last_scene = "res://scenes/main_menu.tscn"





func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
	
func _on_quit_pressed() -> void:
	get_tree().quit()
