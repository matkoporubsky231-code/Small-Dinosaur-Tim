extends CharacterBody2D
const SPEED = 500.0
const JUMP_VELOCITY = -400.0
var time = 0
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity.x -= SPEED * delta
	move_and_slide()
	$AnimatedSprite2D.play("fly")

func prijmi_spravu(sprava: String) -> void:
	if sprava == "zasah_kaktusom":
		set_physics_process(false)
		set_process(false)
	if sprava == "vymaz_kaktusy":
		queue_free()
