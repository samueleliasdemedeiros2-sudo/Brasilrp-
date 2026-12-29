extends Node3D

const CHUNK_SCENE: PackedScene = preload("res://world/terrain/prototype_chunk.tscn")
const CHUNK_SIZE := 48.0
const VIEW_RADIUS := 1

@export var player_path: NodePath
@export var sector_name := "prototype"

var _player: Node3D
var _loaded_chunks: Dictionary = {}
var _center_chunk := Vector2i(2147483647, 2147483647)

func _ready() -> void:
	_player = get_node_or_null(player_path) as Node3D
	if _player == null:
		push_error("ChunkStreamer: player_path must point to the player Node3D.")
		set_process(false)
		return
	_update_chunks()

func _process(_delta: float) -> void:
	var player_chunk := _world_to_chunk(_player.global_position)
	if player_chunk != _center_chunk:
		_update_chunks()

func _world_to_chunk(position: Vector3) -> Vector2i:
	return Vector2i(
		floori(position.x / CHUNK_SIZE + 0.5),
		floori(position.z / CHUNK_SIZE + 0.5)
	)

func _update_chunks() -> void:
	_center_chunk = _world_to_chunk(_player.global_position)
	var required: Dictionary = {}
	for x in range(_center_chunk.x - VIEW_RADIUS, _center_chunk.x + VIEW_RADIUS + 1):
		for z in range(_center_chunk.y - VIEW_RADIUS, _center_chunk.y + VIEW_RADIUS + 1):
			var coordinate := Vector2i(x, z)
			required[coordinate] = true
			if not _loaded_chunks.has(coordinate):
				var chunk := CHUNK_SCENE.instantiate() as Node3D
				chunk.name = "Chunk_%d_%d" % [x, z]
				chunk.position = Vector3(x * CHUNK_SIZE, 0.0, z * CHUNK_SIZE)
				chunk.set("chunk_coordinate", coordinate)
				chunk.set("sector_name", sector_name)
				add_child(chunk)
				_loaded_chunks[coordinate] = chunk

	for coordinate in _loaded_chunks.keys():
		if not required.has(coordinate):
			var old_chunk: Node = _loaded_chunks[coordinate]
			old_chunk.queue_free()
			_loaded_chunks.erase(coordinate)
