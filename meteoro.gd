extends Area2D

@export var velocidade: float = 250.0

func _physics_process(delta: float) -> void:
	# Faz o meteoro cair para baixo
	global_position.y += velocidade * delta
	
	# Se passar do fundo do ecrã, apaga-se para poupar memória
	if global_position.y > 700:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	# Se tocar no jogador
	if body.name == "Jogador":
		if body.has_method("perder_vida") or get_parent().has_method("perder_vida"):
			get_parent().perder_vida()
		queue_free() # Destrói o meteoro ao embater
