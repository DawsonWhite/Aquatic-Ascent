extends AnimatableBody2D
const SPEED = 100.0
const PATROLDISTANCE = 100.0
var direction = 1
var start_x: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_x = position.x
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if position.x >= start_x + PATROLDISTANCE:
		direction = -1
	elif position.x <= start_x - PATROLDISTANCE:
		direction = 1
	position.x+=SPEED*direction*delta
	pass
