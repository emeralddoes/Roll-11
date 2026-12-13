extends VBoxContainer

@onready var changes = load("res://scenes/score_change.tscn")
var score = Globals.score
var timeout = false
func _process(delta: float) -> void:
	
	if score != Globals.score:
		var new_change = changes.instantiate()
		self.add_child(new_change)
		new_change.get_node("text").text =  str(Globals.score - score)
		
		if Globals.score - score < 0:
			new_change.get_node("text").modulate = Color(1.0, 0.0, 0.0, 1.0)
		if Globals.score - score > 0:
			new_change.get_node("text").modulate = Color(0.0, 1.0, 0.0, 1.0)
		score = Globals.score
		wait()
		if get_child_count() > 5 or timeout:
			remove_child(get_child(0))
			get_children().pop_back()
	if timeout:
			remove_child(get_child(0))
			get_children().pop_back()
			timeout = false
		

func wait() -> void:
	await get_tree().create_timer(5).timeout
	timeout = true
