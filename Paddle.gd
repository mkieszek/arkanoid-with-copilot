extends CharacterBody2D

var speed = 400.0

func _ready():
	reset_position()

func reset_position():
	position = Vector2(400, 550)

func _physics_process(delta):
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	
	velocity = direction * speed
	move_and_slide()
	
	# Ogranicz ruch do granic ekranu
	position.x = clamp(position.x, 50, 750)

func is_paddle():
	return true
