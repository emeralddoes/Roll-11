extends Node2D

@onready var review = $review
@onready var food = $Food
var plus = 1
var plus_2 = 1
var plus_3 = 1
var fine = true
var heat = 0

func _ready() -> void:
	review.hide()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(plus)
	if fine:
		if plus >= 0.3:
			plus -= 0.06 * heat * delta
		elif plus >= 0.03:
			plus -= 0.12 * heat  * delta
		else:
			fine = false
		plus_2 -= 0.07 * heat * delta
		plus_3 -= 0.1 * heat * delta
	food.self_modulate = Color(plus, plus_2, plus_3, 1.0)


func _on_v_scroll_bar_value_changed(value: float) -> void:
	if value < 11:
		heat = value * 0.1
	else:
		heat = value
	print(heat)


func _on_serve_pressed() -> void:
	var score = 0
	var reward = 0
	if plus * 10 >= 4 and plus * 10 <= 6:
		reward = 20
		score = 10
	if plus * 10 >= 2 and plus * 10 < 4:
		reward = 10
		score = 5
	if plus * 10 >= 2 and plus * 10 < 4:
		reward = 10
		score = 5

	review.text = str(roundi(10 - plus * 10)) + "/10 Reward:" + str(reward)

	review.show()
