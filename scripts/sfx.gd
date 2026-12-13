extends Node2D

@onready var lose_sfx = [$cough, $Lose]

func play_all_wins():
	$GoodSound.play()
func play_small_win():
	$SmallWin.play()
func play_medium_win():
	$MediumWin.play()
func play_big_win():
	$BigWin.play()
func play_jackpot():
	$Jackpot.play()
func play_level_up():
	$LevelUp.play()
func play_wheel_spin():
	$WheelSpin.play()
func play_lose():
	lose_sfx.pick_random().play()
func play_coin_output():
	$CoinOutput.play()
func play_click():
	$Click.play()
