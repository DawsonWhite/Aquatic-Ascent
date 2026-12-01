extends Sprite2D

@export var next_tank: Node2D
@export var is_final_tank: bool = false
@export var end_screen: CanvasLayer
var unlocked

<<<<<<< Updated upstream
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
=======
@onready var oxygen_bar = get_node("/root/World/Ui")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.update_o2_time(20)
		oxygen_bar.time_left = oxygen_bar.MAX_TIME
>>>>>>> Stashed changes
		if unlocked:
			return
		body.update_o2_time(10)
		unlocked = true
<<<<<<< Updated upstream
	body.activate_checkpoint()
	
=======
		body.activate_checkpoint()
		
		if is_final_tank:
			if end_screen:
				end_screen.show_end_screen()
			return
			
>>>>>>> Stashed changes
	var camera = get_tree().get_first_node_in_group("Camera")
	
	if camera and next_tank:
		camera.show_next_tank(next_tank.global_position)
