extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity.x -= SPEED * delta
	move_and_slide()
	$AnimatedSprite2D.play("run")
	
func prijmi_spravu(sprava: String) -> void:
	if sprava == "vymaz_kaktusy":
		queue_free()
