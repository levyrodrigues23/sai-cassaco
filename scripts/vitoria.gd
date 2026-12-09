extends Control

const TELA_JOGO := "res://cenas/jogo/jogo.tscn"
const TELA_INICIO := "res://cenas/telas/inicio.tscn"


func _ready() -> void:
	var n := Jogo.galinhas_restantes
	$Centro/Caixa/Salvas.text = "%d galinhas salvas" % n if n != 1 else "1 galinha salva"
	_mostrar_galinhas(n)
	$Centro/Caixa/Botoes/JogarDeNovo.pressed.connect(get_tree().change_scene_to_file.bind(TELA_JOGO))
	$Centro/Caixa/Botoes/Inicio.pressed.connect(get_tree().change_scene_to_file.bind(TELA_INICIO))
	$Centro/Caixa/Botoes/JogarDeNovo.grab_focus()


func _mostrar_galinhas(n: int) -> void:
	var modelo: AnimatedSprite2D = $Centro/Caixa/Cena/Galinhas/Modelo
	for i in n:
		var galinha := modelo.duplicate() as AnimatedSprite2D
		galinha.position.x = i * 18
		galinha.flip_h = i % 2 == 1
		$Centro/Caixa/Cena/Galinhas.add_child(galinha)
		galinha.play("ciscando")
		galinha.frame = i % 2
	modelo.queue_free()
