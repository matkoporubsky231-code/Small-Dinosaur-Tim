
extends Node2D

@export var cactus_scene: PackedScene

func _ready() -> void:
	spawn_loop()

func spawn_loop() -> void:
	while is_inside_tree():
		await get_tree().create_timer(randf_range(1.0, 2.5)).timeout
		if cactus_scene:
			var novy_cactus = cactus_scene.instantiate()
			novy_cactus.global_position = global_position
			get_tree().current_scene.add_child(novy_cactus)

func prijmi_spravu(sprava: String) -> void:
	if sprava == "zasah_kaktusom":
		
		set_physics_process(false)
		set_process(false)
		
