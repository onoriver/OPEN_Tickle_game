extends Area2D
var speed = 2.0
var tickle_speed = 10.0
var angle = -4.0
var time = 0.0
func _process(delta: float):
	if main_tickle.F_L == true:
		if main_tickle.toes_tied == true:
			time += delta * tickle_speed
			rotation_degrees = sin(time) * 1
			
		else:
			time += delta * tickle_speed
			rotation_degrees = sin(time) * -8
	else:
		if main_tickle.toes_tied == true:
			time += delta * speed
			rotation_degrees = sin(time) * -1
			
		else:
			time += delta * speed
			rotation_degrees = sin(time) * angle
