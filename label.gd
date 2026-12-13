extends Label
var score: int = 0
var hiscore: int = 0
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
		if score > hiscore:
			hiscore = score
		text ="HI  " + str(hiscore) + "   " + str(score)
func prijmi_spravu(sprava: String) -> void:
	if sprava == "zasah_kaktusom":
		score = -25
		set_physics_process(false)
		set_process(false)
