extends Node2D

@export var ptero_scene: PackedScene


func _ready() -> void:
	spawn_loop()
func spawn_loop() -> void:
	await get_tree().create_timer(randf_range(20.0, 25.0)).timeout
	while is_inside_tree():
		await get_tree().create_timer(randf_range(3.0, 7.0)).timeout
		if ptero_scene:
			var novy_ptero = ptero_scene.instantiate()
			novy_ptero.global_position = global_position
			get_tree().current_scene.add_child(novy_ptero)

func prijmi_spravu(sprava: String) -> void:
	if sprava == "zasah_kaktusom":
		set_physics_process(false)
		set_process(false)
