extends Node2D
class_name main_tickle
@export var feet_left : AnimatedSprite2D
@export var feet_right : AnimatedSprite2D
@export var body_anim : AnimatedSprite2D

var stage = 0
static var oiled = false
static var toes_tied = false
#stage 0 = no tickle

#stage 1 = small tickle

#stage 2 = hard tick;e

#stage 3 = hard tick;e

#stage 4 = burtal(only with special device and oiled feet)

#stage 5 = psychological pressure and stopping


static var F_R = false
static var F_L = false

static var F_R_toes = false
static var F_L_toes = false

func _process(delta):


	Body()
	right_tickle()
	left_tickle()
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



func right_tickle():	
	if F_R == true:
		if oiled == false and toes_tied == false:
			await feet_right.animation_finished
			feet_right.play("tickle_1")
		elif oiled == true and toes_tied == false:
			await feet_right.animation_finished
			feet_right.play("tickle_1_oiled")			
		elif oiled == true and toes_tied == true:
			feet_right.play("toes_tied_oiled")
		elif oiled == false and toes_tied == true:
			feet_right.play("toes_tied_normal")
	else:
		await feet_right.animation_finished
		if oiled == false and toes_tied == false:
			feet_right.play("idle_1")
		elif oiled == true and toes_tied == false:
			feet_right.play("idle_1_oiled")
		elif oiled == true and toes_tied == true:
			feet_right.play("toes_tied_oiled")
		elif oiled == false and toes_tied == true:
			feet_right.play("toes_tied_normal")			
	

func left_tickle():
	if F_L == true:
		if oiled == false and toes_tied == false:
			await feet_left.animation_finished
			feet_left.play("tickle_1")
		elif oiled == true and toes_tied == false:
			await feet_left.animation_finished
			feet_left.play("tickle_1_oiled")			
		elif oiled == true and toes_tied == true:
			feet_left.play("toes_tied_oiled")
		elif oiled == false and toes_tied == true:
			feet_left.play("toes_tied_normal")
	else:
		await feet_left.animation_finished
		if oiled == false and toes_tied == false:
			feet_left.play("idle_1")
		elif oiled == true and toes_tied == false:
			feet_left.play("idle_1_oiled")
		elif oiled == true and toes_tied == true:
			feet_left.play("toes_tied_oiled")
		elif oiled == false and toes_tied == true:
			feet_left.play("toes_tied_normal")		

func _on_oil_on_off_pressed():
	if oiled == true:
		oiled = false
	else:
		oiled = true

func _on_toes_tie_on_off_pressed():
	if toes_tied == true:
		toes_tied = false
	else:
		toes_tied = true


func feet_r_area_entered(area: Area2D):
	print("a")
	F_R = true
func feet_r_area_exited(area: Area2D):
	print("a")
	F_R = false
	for i in range(50):
		Input.warp_mouse(Vector2(900,750))
		await get_tree().create_timer(0.01).timeout	
func feet_l_area_entered(area: Area2D):
	print("a")
	F_L = true
func feet_l_area_exited(area: Area2D):
	print("a")
	F_L = false
	for i in range(50):
		Input.warp_mouse(Vector2(900,750))	
		await get_tree().create_timer(0.01).timeout	
