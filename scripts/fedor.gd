extends Area2D

func _ready() -> void:
	body_entered.connect(func(vo: Node2D) -> void: vo.ficar_lenta())
	$Animacao.play("sumir")
	$Animacao.animation_finished.connect(func(_nome: StringName) -> void: queue_free())
