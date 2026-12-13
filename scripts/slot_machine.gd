extends Node2D

@onready var animation = $Area2D/AnimatedSprite2D
@onready var dot = $Area2D/Dot
@onready var number_two = $Area2D/NumberTwo
@onready var multiplier = $Area2D/Mult
@onready var number_one = $Area2D/NumberOne
@onready var jackpot = $Area2D/Jackpot
@onready var minus = $Area2D/Minus
@onready var level = Globals.level
@onready var numbers = {
	0: "res://Assets/Zahlen/0.png",
	1: "res://Assets/Zahlen/1.png",
	2: "res://Assets/Zahlen/2.png",
	3: "res://Assets/Zahlen/3.png",
	4: "res://Assets/Zahlen/4.png",
	5: "res://Assets/Zahlen/5.png",
}
var number_textures = {}
var one_right = false
var numbers_random = [1,2,3,4,5]
var finished = false


func _ready() -> void:
	for number in numbers:
		number_textures[number] = load(numbers[number])
	if typeof(Globals.multiplier) == TYPE_FLOAT:
		dot.show()
	jackpot.hide()
	animation.animation = str(level)
func _process(delta: float) -> void:
	if level != Globals.level:
			animation.animation = str(Globals.level)
			level = Globals.level
			if level == 1:
				Globals.multiplier = 0.0
			else:
				Globals.multiplier = 0
	if typeof(Globals.multiplier) == TYPE_STRING or  Globals.multiplier >= 0 :
		minus.hide()
	else:
		minus.show()
	if animation.is_playing():
		multiplier.show()
		jackpot.hide()
		if typeof(Globals.multiplier) == TYPE_INT or typeof(Globals.multiplier) == TYPE_STRING:
			number_one.texture = number_textures[numbers_random.pick_random()]
		if typeof(Globals.multiplier) == TYPE_FLOAT:
			number_one.texture = number_textures[numbers_random.pick_random()]
			number_two.texture = number_textures[numbers_random.pick_random()]
		
		if typeof(Globals.multiplier) == TYPE_INT:
			number_one.show()
			dot.hide()
			number_two.hide()
			if not one_right: 
				number_one.position.x += 5
				minus.position.x += 2 
				one_right = true
		if typeof(Globals.multiplier) == TYPE_FLOAT:
			dot.show()
			number_one.show()
			number_two.show()
			if one_right: 
				number_one.position.x -= 5
				minus.position.x -= 2
				one_right = false
	else:
		if typeof(Globals.multiplier) == TYPE_STRING:
			number_one.hide()
			number_two.hide()
			multiplier.hide()
			jackpot.show()
		if typeof(Globals.multiplier) == TYPE_INT:
			if Globals.multiplier >= 0:
				number_one.texture = number_textures[Globals.multiplier]
		
			else:
				var neg_mult = Globals.multiplier
				neg_mult *= -1
				number_one.texture = number_textures[neg_mult]
		if typeof(Globals.multiplier) == TYPE_FLOAT:
			dot.show()
			number_two.texture = number_textures[5]
			if Globals.multiplier > 1.0:
				number_one.texture = number_textures[1]
			else:
				number_one.texture = number_textures[0]

func show_one():
	number_one.show()
func show_two():
	number_two.show()

func _on_animated_sprite_2d_animation_finished() -> void:
	finished = true
