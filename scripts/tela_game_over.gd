extends Control

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	$BotaoVoltar.pressed.connect(reiniciar_partida)

func _process(_delta: float) -> void:
	if visible and Input.is_action_just_pressed("ui_cancel"):
		reiniciar_partida()

func reiniciar_partida() -> void:
	# Esconde os nós antes de reiniciar por segurança técnica
	visible = false
	if has_node("FundoDesfocado"):
		$FundoDesfocado.visible = false
		
	get_tree().paused = false
	get_tree().reload_current_scene()
