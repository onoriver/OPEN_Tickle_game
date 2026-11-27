extends Area2D
var speed = 2.0
var angle = 4.0
var time = 0.0
var tickle_animations = ["tickle_1","tickle_2","tickle_3","tickle_4"]
func _process(delta: float):
	time += delta * speed
	rotation_degrees = sin(time) * angle
func _on_area_entered(area: Area2D):
	main_tickle.F_R = true
func _on_area_exited(area:Area2D):
	main_tickle.F_R = false	
