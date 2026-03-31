extends Node

var score = 0
@onready var coin_count = $coinCount
@onready var timer_count = $timerCount



func add_point():
	score += 1
	if score == 1:
		coin_count.text = "%d coin" % score 
		
		 
	else:
		coin_count.text = "%d coins" % score


func calcTime():
	timer_count.text = "%d timer" % Global.Ttimer		 
