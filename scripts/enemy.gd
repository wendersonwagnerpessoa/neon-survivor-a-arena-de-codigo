extends CharacterBody2D

@export var speed: float = 150.0
var player: CharacterBody2D = null

@onready var hitbox: Area2D = $Hitbox

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _physics_process(_delta: float) -> void:
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		# CHECAGEM DE TOQUE CONTÍNUO:
		# Se o player estiver dentro da Hitbox do inimigo neste frame, causa dano
		for body in hitbox.get_overlapping_bodies():
			if body.is_in_group("player"):
				body.tomar_dano()
