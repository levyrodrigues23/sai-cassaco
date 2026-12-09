extends Control

const TELA_INICIO := "res://cenas/telas/inicio.tscn"

@onready var slider_geral: HSlider = $Centro/Caixa/Grade/SliderGeral
@onready var slider_musica: HSlider = $Centro/Caixa/Grade/SliderMusica
@onready var slider_efeitos: HSlider = $Centro/Caixa/Grade/SliderEfeitos


func _ready() -> void:
	slider_geral.value = _volume_atual("Master")
	slider_musica.value = _volume_atual("Musica")
	slider_efeitos.value = _volume_atual("SFX")
	slider_geral.value_changed.connect(_on_geral_value_changed)
	slider_musica.value_changed.connect(_on_musica_value_changed)
	slider_efeitos.value_changed.connect(_on_efeitos_value_changed)

	$Centro/Caixa/Voltar.pressed.connect(_voltar)
	slider_geral.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("voltar"):
		_voltar()


func _volume_atual(nome_bus: String) -> float:
	var bus := AudioServer.get_bus_index(nome_bus)
	if bus < 0 or AudioServer.is_bus_mute(bus):
		return 0.0
	return db_to_linear(AudioServer.get_bus_volume_db(bus))


func _definir_volume(nome_bus: String, valor: float) -> void:
	var bus := AudioServer.get_bus_index(nome_bus)
	if bus < 0:
		return
	AudioServer.set_bus_volume_db(bus, linear_to_db(valor))
	AudioServer.set_bus_mute(bus, valor <= 0.001)


func _on_geral_value_changed(valor: float) -> void:
	_definir_volume("Master", valor)


func _on_musica_value_changed(valor: float) -> void:
	_definir_volume("Musica", valor)


func _on_efeitos_value_changed(valor: float) -> void:
	_definir_volume("SFX", valor)


func _voltar() -> void:
	get_tree().change_scene_to_file(TELA_INICIO)
