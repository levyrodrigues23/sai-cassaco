extends Control

const TELA_JOGO := "res://cenas/jogo/jogo.tscn"
const TELA_COMANDOS := "res://cenas/telas/comandos.tscn"
const TELA_CONFIGURACOES := "res://cenas/telas/configuracoes.tscn"
const TELA_CREDITOS := "res://cenas/telas/creditos.tscn"

@onready var menu: VBoxContainer = $Menu
@onready var dificuldade: VBoxContainer = $Dificuldade
@onready var olhos: Array[Node] = $Olhos.get_children()


func _ready() -> void:
	$Menu/Jogar.pressed.connect(_abrir_dificuldade)
	$Menu/Comandos.pressed.connect(get_tree().change_scene_to_file.bind(TELA_COMANDOS))
	$Menu/Configuracoes.pressed.connect(get_tree().change_scene_to_file.bind(TELA_CONFIGURACOES))
	$Menu/Creditos.pressed.connect(get_tree().change_scene_to_file.bind(TELA_CREDITOS))
	$Menu/Sair.pressed.connect(get_tree().quit)
	$Menu/Sair.visible = not OS.has_feature("web")

	$Dificuldade/Grade/Facil.pressed.connect(_escolher.bind(0))
	$Dificuldade/Grade/Normal.pressed.connect(_escolher.bind(1))
	$Dificuldade/Grade/Dificil.pressed.connect(_escolher.bind(2))
	$Dificuldade/Grade/Hardcore.pressed.connect(_escolher.bind(3))
	$Dificuldade/Voltar.pressed.connect(_abrir_menu)

	_piscar_olhos()
	_abrir_menu()


func _unhandled_input(event: InputEvent) -> void:
	if dificuldade.visible and event.is_action_pressed("ui_cancel"):
		_abrir_menu()
		get_viewport().set_input_as_handled()


func _abrir_menu() -> void:
	dificuldade.hide()
	menu.show()
	$Menu/Jogar.grab_focus()


func _abrir_dificuldade() -> void:
	menu.hide()
	dificuldade.show()
	var botoes := $Dificuldade/Grade.get_children()
	botoes[clampi(Jogo.dificuldade, 0, botoes.size() - 1)].grab_focus()


func _escolher(nivel: int) -> void:
	Jogo.dificuldade = nivel
	get_tree().change_scene_to_file(TELA_JOGO)


func _piscar_olhos() -> void:
	for par: Node in olhos:
		var animacao := create_tween().set_loops()
		animacao.tween_interval(randf_range(0.8, 2.5))
		animacao.tween_property(par, "modulate:a", 0.0, 0.08)
		animacao.tween_interval(0.15)
		animacao.tween_property(par, "modulate:a", 1.0, 0.08)
