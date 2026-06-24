extends Control

func _ready() -> void:
	# Permite que este nó responda aos cliques mesmo com o jogo pausado
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# Conecta o clique do botão para voltar ao menu principal
	$BotaoMenu.pressed.connect(_on_botao_menu_pressed)

func _on_botao_menu_pressed() -> void:
	get_tree().paused = false # Despausa o jogo antes de mudar de cena
	
	get_tree().change_scene_to_file("res://scenes/menu_principal.tscn")
