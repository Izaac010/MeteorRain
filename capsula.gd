extends Area2D

@export var velocidade: float = 200.0

func _physics_process(delta: float) -> void:
	global_position.y += velocidade * delta
	if global_position.y > 700:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Jogador":
		# Adiciona +10 pontos conforme a regra da prova
		if get_parent().has_method("adicionar_pontos"):
			get_parent().adicionar_pontos(10)
		queue_free()
