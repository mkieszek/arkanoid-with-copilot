extends StaticBody2D

signal brick_destroyed

@onready var sprite = $Sprite2D

func _ready():
	# Area2D jest potrzebne do detekcji kolizji
	pass

func set_color(color: Color):
	var visual_brick = $VisualBrick
	visual_brick.color = color

func destroy():
	brick_destroyed.emit()
	queue_free()

func is_brick():
	return true
