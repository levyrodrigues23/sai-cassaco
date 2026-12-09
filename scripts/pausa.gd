extends CanvasLayer

const TELA_INICIO := "res://cenas/telas/inicio.tscn"


func _ready() -> void:
	$Centro/Caixa/Sim.pressed.connect(_voltar_ao_inicio)
	$Centro/Caixa/Nao.pressed.connect(retomar)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("voltar"):
		if visible:
			retomar()
		else:
			pausar()
		get_viewport().set_input_as_handled()


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		pausar()


func pausar() -> void:
	if visible or _partida_acabou():
		return
	get_tree().paused = true
	show()
	$Centro/Caixa/Nao.grab_focus()


func retomar() -> void:
	hide()
	get_tree().paused = false


func _voltar_ao_inicio() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(TELA_INICIO)


func _partida_acabou() -> bool:
	var jogo := get_parent()
	return jogo != null and jogo.get("acabou") == true
