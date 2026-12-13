
extends Node2D

@export var triceraptor_scene: PackedScene

func _ready() -> void:
	await get_tree().create_timer(randf_range(25.0, 35.0)).timeout
	spawn_loop()

func spawn_loop() -> void:
	while is_inside_tree():
		await get_tree().create_timer(randf_range(5.0, 10.0)).timeout
		if triceraptor_scene:
			var novy_triceraptor = triceraptor_scene.instantiate()
			novy_triceraptor.global_position = global_position
			get_tree().current_scene.add_child(novy_triceraptor)

func prijmi_spravu(sprava: String) -> void:
	if sprava == "zasah_kaktusom":
		
		set_physics_process(false)
		set_process(false)
