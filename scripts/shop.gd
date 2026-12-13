extends Node2D

@onready var score = Globals.score
@onready var score_label = $Score
@onready var price_label_1 = $Items/Item1/Price1
@onready var price_label_2 = $Items/Item2/Price2
@onready var price_label_3 = $Items/Item3/Price3
var price_1 = Globals.price_1
var price_2 = Globals.price_2
var price_3 = Globals.price_3

func play_sound():
	$BuySound.play()

func _ready() -> void:
	update_prices()
	score_label.text = "Coins: " + str(score)

func _process(delta: float) -> void:
	if score != Globals.score:
		score = Globals.score
		score_label.text = "Coins: " + str(score)


func _on_item_1_pressed() -> void:
	price_1 = Globals.price_1
	if Globals.score >= price_1:
		Globals.score -= price_1
		Globals.jackpot_chance -= 0.1
		price_1 *= 2
		update_prices()
		Globals.price_1 = price_1
		play_sound()
		
func _on_item_2_pressed() -> void:
	price_2 = Globals.price_2
	if Globals.score >= price_2:
		Globals.score -= price_2
		price_2 *= 2
		update_prices()
		Globals.price_2 = price_2
		Globals.luck += 5
		play_sound()

func _on_item_3_pressed() -> void:
	price_3 = Globals.price_3
	if Globals.score >= price_3:
		Globals.score -= price_3
		price_3 *= 2
		update_prices()
		Globals.price_3 = price_3
		Globals.multiplier_multiplier += 0.1
		play_sound()

func update_prices():
	price_label_1.text = str(price_1) + " coins"
	price_label_2.text = str(price_2) + " coins"
	price_label_3.text = str(price_3) + " coins"
	

func _on_level_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level.tscn")


func _on_level_button_ready() -> void:
	Globals.last_scene = "res://scenes/shop.tscn"
