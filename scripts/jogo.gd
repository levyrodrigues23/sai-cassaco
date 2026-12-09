class_name Jogo
extends Node2D

const DURACAO := 90.0
const HORA_INICIAL := 22
const HORAS_DE_NOITE := 7
const GALINHAS := 6
const NIVEIS := [
	{"nome": "Fácil", "perde_com": 4, "intervalo": [7.0, 3.0], "max_cassacos": 2, "vel_cassaco": 0.8, "raio_luz": 1.0},
	{"nome": "Normal", "perde_com": 3, "intervalo": [6.0, 2.0], "max_cassacos": 3, "vel_cassaco": 1.0, "raio_luz": 1.0},
	{"nome": "Difícil", "perde_com": 2, "intervalo": [5.0, 1.5], "max_cassacos": 4, "vel_cassaco": 1.2, "raio_luz": 1.0},
	{"nome": "Hardcore", "perde_com": 1, "intervalo": [4.0, 1.0], "max_cassacos": 5, "vel_cassaco": 1.4, "raio_luz": 0.7},
]

const TELA_VITORIA := "res://cenas/telas/vitoria.tscn"
const TELA_DERROTA := "res://cenas/telas/derrota.tscn"

static var galinhas_restantes := GALINHAS
static var dificuldade := 1

var cena_cassaco := preload("res://cenas/jogo/cassaco.tscn")
var cena_galinha := preload("res://cenas/jogo/galinha.tscn")
var cena_fedor := preload("res://cenas/jogo/fedor.tscn")

var tempo := 0.0
var proximo_ataque := 2.0
var levadas := 0
var acabou := false
var nivel: Dictionary = NIVEIS[1]

@onready var vo: CharacterBody2D = $Vo
@onready var escuro: ColorRect = $Escuro
@onready var fundo: Sprite2D = $Fundo
@onready var hora: Label = $HUD/Hora
@onready var contador: Label = $HUD/Galinhas


func _ready() -> void:
	galinhas_restantes = GALINHAS
	nivel = NIVEIS[clampi(dificuldade, 0, NIVEIS.size() - 1)]
	for i in GALINHAS:
		var galinha := cena_galinha.instantiate()
		galinha.position = Vector2(140 + (i % 3) * 20, 92 + int(i / 3.0) * 24)
		$Galinhas.add_child(galinha)
	vo.golpeou.connect($SomVassourada.play)
	escuro.material = escuro.material.duplicate()
	escuro.material.set_shader_parameter("raio", escuro.material.get_shader_parameter("raio") * nivel.raio_luz)
	$Musica.play()
	$Ambiente.play()
	_atualizar_hud()


func _process(delta: float) -> void:
	if acabou:
		return
	tempo += delta
	var progresso := tempo / DURACAO

	escuro.material.set_shader_parameter("posicao_luz", vo.global_position)
	fundo.modulate = Color(0.45, 0.5, 0.85).lerp(Color(1.0, 0.85, 0.7), progresso * progresso)
	$Entradas.modulate = fundo.modulate

	proximo_ataque -= delta
	var max_cassacos: int = mini(1 + int(progresso * nivel.max_cassacos), nivel.max_cassacos)
	if proximo_ataque <= 0.0 and $Cassacos.get_child_count() < max_cassacos:
		_soltar_cassaco()
		proximo_ataque = lerpf(nivel.intervalo[0], nivel.intervalo[1], progresso)

	_atualizar_hud()
	if tempo >= DURACAO:
		_vencer()


func _soltar_cassaco() -> void:
	var entrada: Node2D = get_tree().get_nodes_in_group("entradas").pick_random()
	if entrada.has_method("avisar"):
		entrada.avisar()
	var cassaco := cena_cassaco.instantiate()
	cassaco.position = entrada.global_position
	cassaco.multiplicador_velocidade = nivel.vel_cassaco
	cassaco.apareceu.connect($SomCassaco.play)
	cassaco.pegou_galinha.connect($SomCacarejo.play)
	cassaco.pegou_galinha.connect(vo.falar.bind("pegou"))
	cassaco.atingido.connect(_soltar_fedor)
	cassaco.levou_galinha.connect(_galinha_levada)
	$Cassacos.add_child(cassaco)


func _soltar_fedor(posicao: Vector2) -> void:
	var fedor := cena_fedor.instantiate()
	fedor.position = posicao
	$Efeitos.add_child.call_deferred(fedor)
	$SomFedor.play()
	vo.falar("acerto")


func _galinha_levada() -> void:
	levadas += 1
	galinhas_restantes = GALINHAS - levadas
	_atualizar_hud()
	vo.falar("pedres")
	if levadas >= nivel.perde_com and not acabou:
		acabou = true
		_trocar_tela(TELA_DERROTA)


func _vencer() -> void:
	acabou = true
	get_tree().call_group("cassacos", "fugir")
	$SomGalo.play()
	await get_tree().create_timer(1.5).timeout
	_trocar_tela(TELA_VITORIA)


func _atualizar_hud() -> void:
	var minutos_totais := int(minf(tempo / DURACAO, 1.0) * HORAS_DE_NOITE * 60)
	hora.text = "%02d:%02d  %s" % [(HORA_INICIAL + floori(minutos_totais / 60.0)) % 24, minutos_totais % 60, nivel.nome]
	contador.text = "Galinhas: %d" % (GALINHAS - levadas)


func _trocar_tela(caminho: String) -> void:
	get_tree().change_scene_to_file.call_deferred(caminho)
