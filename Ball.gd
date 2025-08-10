extends RigidBody2D

var speed = 300.0
var initial_velocity = Vector2(200, -300)
var is_moving = false

@onready var main_scene = get_parent()

func _ready():
	connect("body_entered", _on_body_entered)
	reset_position()

func reset_position():
	position = Vector2(400, 500)
	linear_velocity = Vector2.ZERO
	is_moving = false
	
	# Czekaj chwilę, potem wystartuj piłkę
	await get_tree().create_timer(1.0).timeout
	start_ball()

func start_ball():
	is_moving = true
	linear_velocity = initial_velocity

func stop():
	is_moving = false
	linear_velocity = Vector2.ZERO

func _integrate_forces(state):
	if not is_moving:
		return
		
	# Odbij od ścian
	var pos = state.transform.origin
	
	# Lewa i prawa ściana
	if pos.x <= 10:
		linear_velocity.x = abs(linear_velocity.x)
	elif pos.x >= 790:
		linear_velocity.x = -abs(linear_velocity.x)
	
	# Górna ściana
	if pos.y <= 10:
		linear_velocity.y = abs(linear_velocity.y)
	
	# Dolna ściana - piłka spadła
	if pos.y >= 610:
		main_scene._on_ball_fell()
	
	# Utrzymuj stałą prędkość
	if linear_velocity.length() > 0:
		linear_velocity = linear_velocity.normalized() * speed

func _on_body_entered(body):
	if body.has_method("is_paddle"):
		bounce_off_paddle(body)
	elif body.has_method("is_brick"):
		body.destroy()
		bounce_off_brick()

func bounce_off_paddle(paddle):
	var paddle_width = 100
	var hit_pos = (position.x - paddle.position.x) / paddle_width
	hit_pos = clamp(hit_pos, -0.5, 0.5)
	
	var bounce_angle = hit_pos * PI / 3  # Max 60 stopni
	var new_velocity = Vector2(sin(bounce_angle), -cos(bounce_angle)) * speed
	linear_velocity = new_velocity

func bounce_off_brick():
	# Prosta logika odbicia - odwróć kierunek Y
	linear_velocity.y = -linear_velocity.y
