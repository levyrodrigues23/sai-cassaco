extends Control

const TELA_INICIO := "res://cenas/telas/inicio.tscn"

const SONS: Array[String] = [
	"Vozes: José Levy - Ambiente: equipe - Trilha: Memoraphile",
	"Efeitos: artisticdude, bart, Zabuhailo e alys",
]


func _ready() -> void:
	$Centro/Caixa/Sons.text = "\n".join(SONS)
	$Centro/Caixa/Voltar.pressed.connect(_voltar)
	$Centro/Caixa/Voltar.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("voltar"):
		_voltar()


func _voltar() -> void:
	get_tree().change_scene_to_file(TELA_INICIO)
