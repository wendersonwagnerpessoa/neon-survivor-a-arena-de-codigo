extends Area2D

# Variáveis que serão preenchidas pelo Dicionário da Arena ao nascer
var tipo_item: String = ""
var valor_xp: int = 0

func _ready() -> void:
	# Conecta o sinal nativo da Area2D que detecta quando um corpo entra nela
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# Comunica com a Arena para subir o contador de itens
		var arena = get_tree().current_scene
		if arena.has_method("registrar_coleta"):
			arena.registrar_coleta()
			
		# Dá o XP pro jogador
		if body.has_method("adicionar_xp"):
			body.adicionar_xp(valor_xp)
			
		queue_free()
