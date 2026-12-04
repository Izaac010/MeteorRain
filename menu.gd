extends Control

static var velocidade_jogo: float = 300.0

func _on_normal_pressed() -> void:
	velocidade_jogo = 300.0
	print("Dificuldade: Normal")

func _on_rapido_pressed() -> void:
	velocidade_jogo = 450.0
	print("Dificuldade: Rápido")

func _on_jogar_pressed() -> void:
	get_tree().change_scene_to_file("res://jogo.tscn")


func _on_button_pressed() -> void:
	pass # Replace with function body.
