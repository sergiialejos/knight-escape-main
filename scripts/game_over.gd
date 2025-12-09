extends Control

@onready var button_retry = $VBoxContainer/ButtonRetry
@onready var button_menu  = $VBoxContainer/ButtonMenu

func _ready():
	button_retry.pressed.connect(_on_button_retry_pressed)
	button_menu.pressed.connect(_on_button_menu_pressed)


func _on_button_retry_pressed():
	# Vuelve a cargar la escena del juego
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_button_menu_pressed():
	# Vuelve al menú principal
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
