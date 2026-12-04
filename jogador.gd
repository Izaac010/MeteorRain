extends CharacterBody2D

@export var velocidade: float = 400.0

func _physics_process(delta: float) -> void:
	var direcao = 0.0
	
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		direcao -= 1.0
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		direcao += 1.0
		
	velocity.x = direcao * velocidade
	move_and_slide()
	
	# Impedir que o explorador saia dos limites laterais do ecrã
	global_position.x = clamp(global_position.x, 30, 1122)
