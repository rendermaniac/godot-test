extends Node2D

@onready var tile_map : TileMap = $TileMap

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		var mouse_pos : Vector2 = get_global_mouse_position()
		var tile_map_pos :Vector2i = tile_map.local_to_map(mouse_pos)
		
		tile_map.set_cell(0, tile_map_pos, 1, Vector2i(1, 4))
