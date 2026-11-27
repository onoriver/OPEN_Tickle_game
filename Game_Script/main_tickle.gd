extends Node2D
class_name main_tickle
@export var feet_left : AnimatedSprite2D
@export var feet_right : AnimatedSprite2D
@export var body_anim : AnimatedSprite2D

var stage = 0
static var F_R = false

static var F_L = false
func _process(delta):
	feet_right_tickle()
	feet_left_tickle()

	Body()
	if F_L == false and F_R == false:
		if stage == 0:
			await body_anim.animation_finished
			body_anim.play("idle")
		elif not stage == 0:
			body_anim.play("Tickle_1_TO_normal_1")
			stage = 0
			

func Body():

	if (F_L == true or F_R == true) and stage == 0:
		stage = 1
		
		if stage == 1:
			body_anim.play("Tickle_1_T_start_1")
			await body_anim.animation_finished
			stage = 2
			if stage == 2:
				body_anim.play("Tickle_1_T_1")

func feet_left_tickle():
	if F_L == true:
		feet_left.play("tickle_1")
	else:
		await feet_left.animation_finished
		feet_left.stop()
func feet_right_tickle():
	if F_R == true:
		feet_right.play("tickle_1")
	else:
		await feet_right.animation_finished
		feet_right.stop()	
