extends Area2D

signal apareceu
signal pegou_galinha
signal atingido(posicao: Vector2)
signal levou_galinha

enum Estado { AVISO, INDO, LEVANDO, FUGINDO }

const VEL_INDO := 40.0
const VEL_LEVANDO := 30.0
const VEL_FUGINDO := 90.0

var estado := Estado.AVISO
var entrada := Vector2.ZERO
var galinha: Node2D = null
var multiplicador_velocidade := 1.0

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var olhos: Sprite2D = $Olhos


func _ready() -> void:
	entrada = global_position
	sprite.visible = false
	$Corpo.disabled = true
	body_entered.connect(_tocou_galinha)
	$Aviso.timeout.connect(_entrar)


func _entrar() -> void:
	estado = Estado.INDO
	olhos.visible = false
	sprite.visible = true
	$Corpo.disabled = false
	apareceu.emit()


func _physics_process(delta: float) -> void:
	match estado:
		Estado.INDO:
			var alvo := _galinha_mais_proxima()
			if alvo == null:
				fugir()
			else:
				_andar_para(alvo.global_position, VEL_INDO, "andando", delta)
		Estado.LEVANDO:
			if _andar_para(entrada, VEL_LEVANDO, "carregando", delta):
				levou_galinha.emit()
				galinha.queue_free()
				queue_free()
		Estado.FUGINDO:
			if _andar_para(entrada, VEL_FUGINDO, "fugindo", delta):
				queue_free()


func _andar_para(destino: Vector2, velocidade: float, animacao: String, delta: float) -> bool:
	sprite.play(animacao)
	sprite.flip_h = destino.x < global_position.x
	global_position = global_position.move_toward(destino, velocidade * multiplicador_velocidade * delta)
	return global_position.distance_to(destino) < 1.0


func _galinha_mais_proxima() -> Node2D:
	var melhor: Node2D = null
	for g in get_tree().get_nodes_in_group("galinhas"):
		if not g.carregada and (melhor == null or position.distance_to(g.position) < position.distance_to(melhor.position)):
			melhor = g
	return melhor


func _tocou_galinha(corpo: Node2D) -> void:
	if estado != Estado.INDO or corpo.carregada:
		return
	galinha = corpo
	galinha.ser_pega()
	estado = Estado.LEVANDO
	pegou_galinha.emit()


func levar_vassourada() -> void:
	if estado == Estado.AVISO or estado == Estado.FUGINDO:
		return
	if galinha != null:
		galinha.ser_solta(global_position)
		galinha = null
	atingido.emit(global_position)
	fugir()


func fugir() -> void:
	estado = Estado.FUGINDO
	$Corpo.set_deferred("disabled", true)
