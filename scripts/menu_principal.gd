extends Control

func _ready() -> void:
	# Conecta o clique dos botões às funções correspondentes
	$BotaoNovoJogo.pressed.connect(_on_novo_jogo_pressed)
	$BotaoSair.pressed.connect(_on_sair_pressed)

func _on_novo_jogo_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/arena.tscn")

func _on_sair_pressed() -> void:
	# Fecha o jogo
	get_tree().quit()
