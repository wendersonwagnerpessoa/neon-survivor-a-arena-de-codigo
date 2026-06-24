extends Node2D

# Banco de dados dos inimigos
var enemy_types = {
	"bug_comum": {"speed": 70, "hp": 10},
	"glitch_rapido": {"speed": 130, "hp": 5}
}

# Dicionário dos itens
var tabela_itens = {
	"bit": {"xp": 5},
	"byte": {"xp": 15}
}

@export var enemy_scene: PackedScene
@export var cena_item: PackedScene

# Sistema de Vitória
var itens_coletados: int = 0
const META_ITENS: int = 25

@onready var contador_label: Label = $CanvasLayer/ContadorLabel 

func _ready() -> void:
	# Conecta os Timers via código
	$InimigoTimer.timeout.connect(_on_inimigo_timer_timeout)
	$ItemTimer.timeout.connect(_on_item_timer_timeout)
	
	# Atualiza o texto inicial da tela
	atualizar_ui_contador()

# Chamado a cada 2 segundos pelo InimigoTimer
func _on_inimigo_timer_timeout() -> void:
	# Escolhe aleatoriamente se nasce um comum ou um rápido
	var tipos = ["bug_comum", "glitch_rapido"]
	var tipo_sorteado = tipos.pick_random()
	spawn_enemy(tipo_sorteado)

# Chamado a cada 3 segundos pelo ItemTimer
func _on_item_timer_timeout() -> void:
	var tipos = ["bit", "byte"]
	var tipo_sorteado = tipos.pick_random()
	spawnar_item_aleatorio(tipo_sorteado)

# --- FUNÇÃO DE VITÓRIA ---
func registrar_coleta() -> void:
	itens_coletados += 1
	atualizar_ui_contador()
	
	if itens_coletados >= META_ITENS:
		vencer_jogo()

func atualizar_ui_contador() -> void:
	if contador_label:
		contador_label.text = "Código Compilado: " + str(itens_coletados) + " / " + str(META_ITENS)

func vencer_jogo() -> void:
	print("SISTEMA DEPURADO COM SUCESSO! VOCÊ VENCEU!")
	
	# Busca a tela de vitória dentro do CanvasLayer
	if has_node("CanvasLayer/TelaVitoria"):
		$CanvasLayer/TelaVitoria.visible = true # Faz a tela aparecer
		get_tree().paused = true # Pausa os inimigos e o player ao fundo


# --- LOGICA DE SPAWN DOS INIMIGOS COM EVITAÇÃO DE PAREDE ---
func spawn_enemy(type: String) -> void:
	if not enemy_scene: return
	var new_enemy = enemy_scene.instantiate()
	var data = enemy_types[type]
	new_enemy.speed = data["speed"]
	
	# Usamos um laço 'while' para garantir que ele ache um lugar seguro
	var posicao_segura = false
	var tentativa_posicao = Vector2.ZERO
	
	while not posicao_segura:
		# Sorteia baseado nas proporções internas do mapa
		tentativa_posicao.x = randf_range(150, 1750)
		tentativa_posicao.y = randf_range(150, 950)
		
		# Faz um teste de espaço físico na memória antes de colocar o inimigo
		var espaco_livre = verificar_espaco_livre(tentativa_posicao, 20.0) # 20px de raio de segurança
		if espaco_livre:
			posicao_segura = true
			
	new_enemy.global_position = tentativa_posicao
	$Enemies.add_child(new_enemy)

# --- LOGICA DE SPAWN DOS ITENS COM EVITAÇÃO DE PAREDE ---
func spawnar_item_aleatorio(tipo: String) -> void:
	if not cena_item: return
	var novo_item = cena_item.instantiate()
	var dados = tabela_itens[tipo]
	novo_item.tipo_item = tipo
	novo_item.valor_xp = dados["xp"]
	
	var posicao_segura = false
	var tentativa_posicao = Vector2.ZERO
	
	while not posicao_segura:
		tentativa_posicao.x = randf_range(150, 1750)
		tentativa_posicao.y = randf_range(150, 950)
		
		var espaco_livre = verificar_espaco_livre(tentativa_posicao, 15.0) # 15px de raio de segurança
		if espaco_livre:
			posicao_segura = true
			
	novo_item.global_position = tentativa_posicao
	
	if has_node("Itens"):
		$Itens.add_child(novo_item)
	else:
		add_child(novo_item)


# --- FUNÇÃO AUXILIAR DE CHECAGEM DE FÍSICA ---
# Essa função cria um círculo virtual invisível e checa se bateu em alguma parede (StaticBody2D)
func verificar_espaco_livre(posicao: Vector2, raio: float) -> bool:
	var query = CircleShape2D.new()
	query.radius = raio
	
	var parametros = PhysicsShapeQueryParameters2D.new()
	parametros.shape = query
	parametros.transform = Transform2D(0, posicao)
	# Garante que vai checar contra corpos estáticos (camada das paredes)
	parametros.collision_mask = 1 
	
	var resultado = get_world_2d().direct_space_state.intersect_shape(parametros)
	
	# Se o resultado for vazio (size == 0), significa que não bateu em nenhum obstáculo!
	return resultado.size() == 0
