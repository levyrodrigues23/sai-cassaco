extends CharacterBody2D

const VELOCIDADE := 12.0
const CERCADO := Rect2(132, 82, 56, 46)

var carregada := false
var direcao := Vector2.ZERO


func _ready() -> void:
	$Sprite.play("ciscando")
	$Sprite.frame = randi() % 2
	$TrocarDirecao.timeout.connect(_trocar_direcao)


func _physics_process(_delta: float) -> void:
	if carregada:
		return
	velocity = direcao * VELOCIDADE
	move_and_slide()
	if not CERCADO.has_point(global_position):
		direcao = global_position.direction_to(CERCADO.get_center())
	if direcao.x != 0.0:
		$Sprite.flip_h = direcao.x < 0.0


func _trocar_direcao() -> void:
	direcao = Vector2.ZERO if randf() < 0.3 else Vector2.from_angle(randf() * TAU)
	$TrocarDirecao.start(randf_range(0.8, 2.0))


func ser_pega() -> void:
	carregada = true
	visible = false
	$Corpo.set_deferred("disabled", true)


func ser_solta(onde: Vector2) -> void:
	carregada = false
	visible = true
	global_position = onde
	$Corpo.set_deferred("disabled", false)
