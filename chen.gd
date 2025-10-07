extends CharacterBody2D
@onready var end_state:Control = $"../CanvasLayer/endgame"

var garvity = 1000
var move_speed = 100
var jump_force = 300
var is_death = false
func _physics_process(delta):
	# Add the gravity.
	# 应用重力
	if not is_death:		
		velocity.y += garvity * delta
		# 向右移动
		velocity.x = move_speed
		# 更新位置
		move_and_slide()
		if is_on_floor() or is_on_wall() or ( position.y < 0 or position.y > 648):
			is_death = true
	else:
		end_state.visible = true
func _input(event):
	if event.is_action_pressed("jump"):
		velocity.y = -jump_force
	   
	
