extends Control

@onready var main_buttons: VBoxContainer = $"Main Buttons"
@onready var option: Panel = $Option

func _ready():
	main_buttons.visible = true
	option.visible = false

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Game file.tscn")
	
func _on_option_pressed() -> void:
	main_buttons.visible = false
	option.visible = true


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_back_Options_pressed() -> void:
	_ready()
