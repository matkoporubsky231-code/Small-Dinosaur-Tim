extends Label
var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = str(score)
	_bigger()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _bigger() -> void:
	while is_inside_tree():
		await get_tree().create_timer(0.1).timeout
		score += 1
		text = str(score)
