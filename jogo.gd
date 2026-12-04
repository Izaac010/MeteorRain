extends Node2D

var pontos: int = 0
var vidas: int = 3
var tempo_jogo: float = 0.0
var multiplicador_velocidade: float = 1.0

@onready var pontos_label: Label = $HUD/PontosLabel
@onready var vidas_label: Label = $HUD/VidasLabel

const METEORO_SCENE = preload("res://meteoro.tscn")
const CAPSULA_SCENE = preload("res://capsula.tscn")

func _process(delta: float) -> void:
	tempo_jogo += delta
	
	if tempo_jogo >= 20.0:
		multiplicador_velocidade = 1.4
	
	
	if tempo_jogo >= 40.0 or pontos >= 100:
		get_tree().change_scene_to_file("res://fim_de_jogo.tscn")

func adicionar_pontos(valor: int) -> void:
	pontos += valor
	pontos_label.text = "Pontos: " + str(pontos)

func perder_vida() -> void:
	vidas -= 1
	vidas_label.text = "Vidas: " + str(vidas)
	
	if vidas <= 0:
		get_tree().change_scene_to_file("res://fim_de_jogo.tscn")

func _on_timer_meteoro_timeout() -> void:
	var meteoro = METEORO_SCENE.instantiate()
	meteoro.global_position = Vector2(randf_range(50, 1100), -50)
	meteoro.velocidade *= multiplicador_velocidade
	add_child(meteoro)

func _on_timer_capsula_timeout() -> void:
	var capsula = CAPSULA_SCENE.instantiate()
	capsula.global_position = Vector2(randf_range(50, 1100), -50)
	capsula.velocidade *= multiplicador_velocidade
	add_child(capsula)
