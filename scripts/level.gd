extends Node2D
#onready var
@onready var level = Globals.level
@onready var score = Globals.score
@onready var level_up_allowed = Globals.level_up_allowed
@onready var score_label = $ScoreStuff/Score
@onready var slot_machines = load("res://scenes/slot_machine.tscn")
@onready var bet_field = $Input/Bet
@onready var coin_output = $Visuals/coin_output
@onready var luck = Globals.luck
@onready var sfx = $SFX
@onready var coin_effect = $Visuals/CoinEffect
@onready var vfx = $Visuals/VFX
@onready var level_display = $LevelStuff/LevelDisplay
@onready var slot_machine_parent = $SlotMachine

#var
var click_finish = false
var random = 0
var jackpot_roll = 0
var jackpot_chance = Globals.jackpot_chance
var bet = 0
var mouse_inside = false
var inital_bet = 0

#small func

func _on_texture_button_pressed() -> void:
	if slot_machine_parent.get_child(0).get_child(0).get_child(0).is_playing():
		return
	$SlotMachine.get_child(0).get_child(0).get_child(0).play()
	
	
	if Globals.level == 1:
		slot_machine_parent.get_child(0).show_one()
		slot_machine_parent.get_child(0).show_two()
	else:
		slot_machine_parent.get_child(0).show_one()
		
		
	await slot_machine_parent.get_child(0).get_child(0).get_child(0).animation_finished
	Globals.score -= bet
	random_range()
	Globals.score += bet * Globals.multiplier_multiplier
	if bet > inital_bet:
		win_fx()
	if bet < inital_bet:
		lose_fx()
	bet = bet_field.value
	

func _ready() -> void:
	var slot_machine = slot_machines.instantiate()
	slot_machine_parent.add_child(slot_machine)
	slot_machine.position = Vector2(900, 410)
	score_label.text = "Coins: " + str(score)
	level_display.text = "Level: "+ str(level)



	
func _on_bet_value_changed(value: float) -> void:
	if value > Globals.score:
		value = Globals.score
		bet_field.value = value
	bet = value

func _on_shop_button_pressed() -> void:
	sfx.play_click()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")
	
	

func _on_all_in_pressed() -> void:
	bet = Globals.score
	bet_field.value = Globals.score

#fx
func all_wins_fx():
	sfx.play_all_wins()
	vfx.show()
	vfx.end = false
	vfx.showing = true

	

#big func
func _process(delta: float) -> void:
	
	if bet_field.value > Globals.score:
		bet_field.value = Globals.score
	if score != Globals.score:
		score = Globals.score
		score_label.text = "Coins: " + str(score)

	
func lose_fx():
	sfx.play_lose()
func win_fx():
	if bet > inital_bet:
		all_wins_fx()
		
	if bet > inital_bet and bet < 10000:
		coin_output.amount = bet
		coin_output.emitting = true
	elif bet > inital_bet and bet >= 10000:
		coin_output.amount = 10000
		coin_output.emitting = true

	if bet - inital_bet <= 100 and bet - inital_bet >= 1:
		coin_effect.amount = bet
		coin_effect.emitting = true
		sfx.play_small_win()
	elif bet - inital_bet <= 1000:
		coin_effect.amount = bet
		coin_effect.emitting = true
		sfx.play_medium_win()
	elif bet - inital_bet > 1000:
		sfx.play_big_win()
		vfx.showing = true
		if bet > inital_bet and bet < 10000:
			coin_effect.amount = bet
			coin_effect.emitting = true
		elif bet > inital_bet and bet >= 10000:
			coin_effect.amount = 10000
			coin_effect.emitting = true
	

func random_range():
	inital_bet = bet
	luck = Globals.luck
	random= randi_range(1, 100)
	jackpot_roll = randf_range(0.0, 10.0)
	jackpot_chance = Globals.jackpot_chance
	calculate_output()

func calculate_output():
	
	if jackpot_roll >= jackpot_chance:
		jackpot()
	else:
		match level:
			1:
				if random <= 50 - luck :
					bet *= 0.5
					Globals.multiplier = 0.5
				elif random >= 50 - luck :
					bet *= 1.5
					Globals.multiplier = 1.5
					level_up_allowed = true
					Globals.level_up_allowed = true
			2:
				if random <= 55 - luck:
					bet *= 0
					Globals.multiplier = 0
				elif random <= 95 - luck:
					bet *= 1
					Globals.multiplier = 1
				else:
					bet *= 2
					Globals.multiplier = 2
					level_up_allowed = true
					Globals.level_up_allowed = true
			3:
				if random <= 70 - luck:
					bet *= -1
					Globals.multiplier = -1
				elif random <= 140 - luck:
					bet *= 1
					Globals.multiplier = 1
				else:
					bet *= 3
					Globals.multiplier = 3
					level_up_allowed = true
					Globals.level_up_allowed = true
			4:
				if random <= 120 - luck:
					bet *= -2
					Globals.multiplier = -2
				elif random <= 250 - luck:
					bet *= 2
					Globals.multiplier = 2
				else:
					bet *= 4
					Globals.multiplier = 4
					level_up_allowed = true
					Globals.level_up_allowed = true
			5:
				if random <= 100 - luck:
					bet *= -5
					Globals.multiplier = -5
				elif random <= 300:
					bet *= 0
					Globals.multiplier = 0
				elif random <= 550 - luck:
					bet *= 2
					Globals.multiplier = 2
				else:
					bet *= 11
					Globals.multiplier = 11

func jackpot():
	Globals.multiplier = "Jackpot"
	if level != 5:
		var jackpot_multipliers = {
			1 : 1.5,
			2: 2,
			3: 3,
			4: 4,
		}
		bet *= jackpot_multipliers[level] * 3
		level_up_allowed = true
		Globals.level_up_allowed = true
	elif level == 5:
		bet *= 11 * 3





func _on_bg_ready() -> void:
	Globals.last_scene = "res://scenes/Level.tscn"


func _on_levelup_pressed() -> void:
	if level_up_allowed:
		Globals.level += 1
		level = Globals.level
		level_up_allowed = false
		Globals.level_up_allowed = false
		level_display.text = "Level: "+ str(level)
		sfx.play_level_up()
		sfx.play_click()
