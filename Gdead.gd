extends Node

const CESTA_K_OBRAZKU = "res://deadscreen1.png"
var obrazok_zobrazeny: bool = false

func aktivuj_udalost(sprava: String) -> void:
	if obrazok_zobrazeny:
		return
	
	zobraz_obrazok_cez_obrazovku()
	get_tree().root.propagate_call("prijmi_spravu", [sprava])

func zobraz_obrazok_cez_obrazovku() -> void:
	var textura = load(CESTA_K_OBRAZKU)
	if textura == null:
		return
		
	obrazok_zobrazeny = true
	
	var vrstva = CanvasLayer.new()
	vrstva.layer = 100
	
	var pozadie = ColorRect.new()
	pozadie.color = Color.GRAY
	pozadie.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	vrstva.add_child(pozadie)
	
	var obrazok = TextureRect.new()
	obrazok.texture = textura
	obrazok.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	obrazok.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	obrazok.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	obrazok.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	vrstva.add_child(obrazok)
	
	get_tree().current_scene.add_child(vrstva)
	
	
	await get_tree().create_timer(3.0, true).timeout
	if is_instance_valid(vrstva):
		vrstva.queue_free()
	obrazok_zobrazeny = false
	
	get_tree().root.propagate_call("prijmi_spravu", ["vymaz_kaktusy"])
