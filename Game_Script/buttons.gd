extends Node2D


func _on_oil_on_off_pressed():
	if main_tickle.oiled == true:
		main_tickle.oiled = false
	else:
		main_tickle.oiled = true
