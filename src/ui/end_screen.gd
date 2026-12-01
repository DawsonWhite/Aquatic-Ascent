extends CanvasLayer

func _ready() -> void:
	visible = false

func show_end_screen() -> void:
	visible = true
	get_tree().paused = true

func _on_play_again_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://src/world/world.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
