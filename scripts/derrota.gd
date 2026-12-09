extends Control

const TELA_JOGO := "res://cenas/jogo/jogo.tscn"
const TELA_INICIO := "res://cenas/telas/inicio.tscn"


func _ready() -> void:
	$Centro/Caixa/Botoes/JogarDeNovo.pressed.connect(get_tree().change_scene_to_file.bind(TELA_JOGO))
	$Centro/Caixa/Botoes/Inicio.pressed.connect(get_tree().change_scene_to_file.bind(TELA_INICIO))
	$Centro/Caixa/Botoes/JogarDeNovo.grab_focus()
	var cassaco: AnimatedSprite2D = $Centro/Caixa/Cena/Cassaco
	var fuga := create_tween().set_loops()
	fuga.tween_property(cassaco, "position:x", 224.0, 2.5).from(-24.0)
	fuga.tween_interval(0.8)
