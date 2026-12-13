extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	var skin: int = randi_range(1, 3)
	if skin == 1:
		$AnimatedSprite2D.play("cactus1")
	if skin == 2:
		$AnimatedSprite2D.play("cactus2")
	if skin == 3:
		$AnimatedSprite2D.play("cactus3")

func _physics_process(delta: float) -> void:
	velocity.x -= SPEED * delta
	move_and_slide()

func prijmi_spravu(sprava: String) -> void:
	if sprava == "vymaz_kaktusy":
		queue_free()
