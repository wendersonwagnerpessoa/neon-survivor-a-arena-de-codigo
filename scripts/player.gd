extends CharacterBody2D

@export var speed: float = 400.0

# Cria uma referência direta ao nó de visual do Player
@onready var sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Variáveis de Vida
var vida_maxima: float = 100.0
var vida_atual: float = vida_maxima

# Referência para a Barra Física em PNG
@onready var health_bar: TextureProgressBar = $"../CanvasLayer/HealthBar"

func _ready() -> void:
	add_to_group("player")
	# Garante que a barra comece cheia na tela
	if health_bar:
		health_bar.max_value = vida_maxima
		health_bar.value = vida_atual

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction != Vector2.ZERO:
		velocity = direction * speed
		if direction.x > 0:
			sprite_2d.flip_h = false
		elif direction.x < 0:
			sprite_2d.flip_h = true
	else:
		velocity = Vector2.ZERO

	move_and_slide()

# FUNÇÃO QUE RECEBE O HIT (Retira 1% da vida)
func tomar_dano() -> void:
	vida_atual -= 1.0
	
	# Atualiza a barra física de PNG na tela
	if health_bar:
		health_bar.value = vida_atual
		
	print("Vida do player: ", vida_atual, "%")
	
	if vida_atual <= 0:
		game_over()

func game_over() -> void:
	print("GAME OVER: O sistema corrompeu!")
	
	# Busca a tela de game over no CanvasLayer
	var tela_over = get_node("../CanvasLayer/TelaGameOver")
	if tela_over:
		tela_over.visible = true # Ativa o pop-up
		
		# Busca o nó do desfoque e força ele a ficar visível
		var blur_fundo = tela_over.get_node("FundoDesfocado")
		if blur_fundo:
			blur_fundo.visible = true
			
		get_tree().paused = true # Pausa o jogo ao fundo
