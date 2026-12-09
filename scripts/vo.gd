extends CharacterBody2D

signal golpeou

const VELOCIDADE := 70.0

const FALAS := {
	"acerto": [
		["Bicho fedorento!", "res://assets/audio/voz/bicho_fedorento.ogg"],
		["Sai daqui!", "res://assets/audio/voz/sai_daqui.ogg"],
		["Deixe minhas galinha quieta!", "res://assets/audio/voz/deixe_minhas_galinhas.ogg"],
	],
	"pegou": [
		["Corra não!", "res://assets/audio/voz/corra_nao.ogg"],
		["Pega!", "res://assets/audio/voz/pega.ogg"],
	],
	"catinga": [["Ai, que catinga!", "res://assets/audio/voz/que_catinga.ogg"]],
	"pedres": [["AAAAAAAAH!", "res://assets/audio/voz/grito.ogg"]],
}

var golpeando := false

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var vassoura: Area2D = $Vassoura
@onready var espera: Timer = $Espera
@onready var lentidao: Timer = $Lentidao
@onready var balao: Label = $Balao
@onready var voz: AudioStreamPlayer = $Voz


func _ready() -> void:
	$Balao/Duracao.timeout.connect(balao.hide)


func _physics_process(_delta: float) -> void:
	var direcao := Input.get_vector("mover_esquerda", "mover_direita", "mover_cima", "mover_baixo")
	var velocidade := VELOCIDADE * (0.5 if not lentidao.is_stopped() else 1.0)
	velocity = direcao * velocidade
	move_and_slide()

	if direcao.x != 0.0:
		sprite.flip_h = direcao.x < 0.0
		vassoura.scale.x = -1.0 if direcao.x < 0.0 else 1.0

	if Input.is_action_just_pressed("vassourada") and espera.is_stopped():
		golpear()

	if not golpeando:
		sprite.play("andando" if direcao != Vector2.ZERO else "parada")
	sprite.modulate = Color(0.6, 1.0, 0.6) if not lentidao.is_stopped() else Color.WHITE


func golpear() -> void:
	golpeando = true
	espera.start()
	sprite.play("vassourada")
	golpeou.emit()
	for cassaco in vassoura.get_overlapping_areas():
		cassaco.levar_vassourada()
	await sprite.animation_finished
	golpeando = false


func ficar_lenta() -> void:
	lentidao.start()
	falar("catinga")


func falar(chave: String) -> void:
	if balao.visible:
		return
	var fala: Array = FALAS[chave].pick_random()
	balao.text = fala[0]
	balao.show()
	$Balao/Duracao.start()
	voz.stream = load(fala[1])
	voz.play()
