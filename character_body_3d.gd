extends CharacterBody3D

var speed = 15.0
var turn_speed = 2.5

func _physics_process(delta):
	var move_dir = Input.get_axis("ui_down", "ui_up")
	var turn_dir = Input.get_axis("ui_right", "ui_left")
	
	if move_dir != 0:
		rotate_y(turn_dir * turn_speed * delta)
		
	if not is_on_floor():
		velocity.y -= 9.8 * delta
		
	velocity.x = transform.basis.z.x * move_dir * speed
	velocity.z = transform.basis.z.z * move_dir * speed
	move_and_slide()
