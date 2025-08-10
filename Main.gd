extends Node2D

@export var brick_scene: PackedScene = preload("res://Brick.tscn")
@export var rows = 5
@export var columns = 10

var score = 0
var lives = 3
var bricks_remaining = 0

@onready var ball = $Ball
@onready var paddle = $Paddle
@onready var score_label = $UI/ScoreLabel
@onready var lives_label = $UI/LivesLabel
@onready var game_over_label = $UI/GameOverLabel
@onready var restart_button = $UI/RestartButton

func _ready():
	setup_game()
	restart_button.pressed.connect(_on_restart_pressed)

func setup_game():
	# Wyczyść istniejące klocki
	for child in get_children():
		if child.has_method("is_brick"):
			child.queue_free()
	
	# Stwórz klocki
	create_bricks()
	
	# Reset piłki i paletki
	ball.reset_position()
	paddle.reset_position()
	
	# Reset UI
	score = 0
	lives = 3
	update_ui()
	game_over_label.visible = false
	restart_button.visible = false

func create_bricks():
	bricks_remaining = 0
	var brick_width = 70
	var brick_height = 20
	var start_x = (800 - (columns * brick_width)) / 2
	var start_y = 50
	
	for row in rows:
		for col in columns:
			var brick = brick_scene.instantiate()
			brick.position.x = start_x + col * brick_width + brick_width / 2
			brick.position.y = start_y + row * brick_height + brick_height / 2
			
			# Różne kolory dla różnych rzędów
			var color = Color.WHITE
			match row:
				0: color = Color.RED
				1: color = Color.ORANGE
				2: color = Color.YELLOW
				3: color = Color.GREEN
				4: color = Color.BLUE
			
			brick.set_color(color)
			brick.brick_destroyed.connect(_on_brick_destroyed)
			add_child(brick)
			bricks_remaining += 1

func _on_brick_destroyed():
	score += 10
	bricks_remaining -= 1
	update_ui()
	
	if bricks_remaining <= 0:
		win_game()

func _on_ball_fell():
	lives -= 1
	update_ui()
	
	if lives <= 0:
		game_over()
	else:
		ball.reset_position()

func update_ui():
	score_label.text = "Score: " + str(score)
	lives_label.text = "Lives: " + str(lives)

func game_over():
	game_over_label.text = "GAME OVER!"
	game_over_label.visible = true
	restart_button.visible = true
	ball.stop()

func win_game():
	game_over_label.text = "YOU WIN!"
	game_over_label.visible = true
	restart_button.visible = true
	ball.stop()

func _on_restart_pressed():
	setup_game()
