extends Control

@onready var button_knight  = $VBoxContainer/ButtonKnight
@onready var button_templar = $VBoxContainer/ButtonTemplar

func _ready():
	button_knight.pressed.connect(_on_button_knight_pressed)
	button_templar.pressed.connect(_on_button_templar_pressed)


func _on_button_knight_pressed():
	GameState.selected_player_scene = load("res://scenes/player.tscn")
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_button_templar_pressed():
	GameState.selected_player_scene = load("res://scenes/templar_player.tscn")
	get_tree().change_scene_to_file("res://scenes/game.tscn")
