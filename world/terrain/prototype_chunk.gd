extends Node3D

const CHUNK_SIZE := 48.0

@export var chunk_coordinate := Vector2i.ZERO
@export var sector_name := "prototype"

var _rng := RandomNumberGenerator.new()
var _materials: Dictionary = {}

func _ready() -> void:
	_rng.seed = hash("%s:%d:%d" % [sector_name, chunk_coordinate.x, chunk_coordinate.y])
	_materials = {
		"grass": _material(Color(0.22, 0.42, 0.19)),
		"road": _material(Color(0.15, 0.16, 0.17)),
		"line": _material(Color(0.9, 0.8, 0.48)),
		"wall": _material(Color(0.72, 0.61, 0.46)),
		"roof": _material(Color(0.42, 0.25, 0.19)),
		"trunk": _material(Color(0.28, 0.18, 0.1)),
		"leaves": _material(Color(0.13, 0.32, 0.12))
	}
	_create_ground()
	_create_road()
	_create_houses()
	_create_trees()

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	return material

func _create_ground() -> void:
	var body := StaticBody3D.new()
	body.name = "Terrain"
	add_child(body)
	_add_box(body, Vector3(CHUNK_SIZE, 0.4, CHUNK_SIZE), Vector3(0, -0.2, 0), _materials["grass"], true)

func _create_road() -> void:
	var road := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(CHUNK_SIZE, 0.04, 7.0)
	road.mesh = mesh
	road.position = Vector3(0, 0.025, 0)
	road.material_override = _materials["road"]
	add_child(road)

	var center_line := MeshInstance3D.new()
	var line_mesh := BoxMesh.new()
	line_mesh.size = Vector3(CHUNK_SIZE, 0.025, 0.12)
	center_line.mesh = line_mesh
	center_line.position = Vector3(0, 0.052, 0)
	center_line.material_override = _materials["line"]
	add_child(center_line)

func _create_houses() -> void:
	var positions := [
		Vector3(-15, 0, -14), Vector3(-15, 0, 14),
		Vector3(15, 0, -14), Vector3(15, 0, 14)
	]
	for index in positions.size():
		var position: Vector3 = positions[index]
		var house := StaticBody3D.new()
		house.name = "House_%d" % index
		house.position = position
		add_child(house)
		var wall_height := _rng.randf_range(3.0, 4.2)
		_add_box(house, Vector3(6.0, wall_height, 5.5), Vector3(0, wall_height * 0.5, 0), _materials["wall"], true)
		_add_box(house, Vector3(6.6, 0.7, 6.1), Vector3(0, wall_height + 0.25, 0), _materials["roof"], false)

func _create_trees() -> void:
	for index in 8:
		var tree_position := Vector3(
			_rng.randf_range(-21.0, 21.0),
			0.0,
			_rng.randf_range(-21.0, 21.0)
		)
		if absf(tree_position.z) < 5.0 or absf(tree_position.x) > 11.0:
			continue

		var tree := Node3D.new()
		tree.name = "Tree_%d" % index
		tree.position = tree_position
		add_child(tree)
		_add_cylinder(tree, 0.22, 2.0, Vector3(0, 1.0, 0), _materials["trunk"])
		_add_sphere(tree, 1.05, Vector3(0, 2.5, 0), _materials["leaves"])

func _add_box(parent: Node3D, size: Vector3, offset: Vector3, material: Material, collision: bool) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.position = offset
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)
	if collision:
		var shape_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		shape_node.shape = shape
		shape_node.position = offset
		parent.add_child(shape_node)

func _add_cylinder(parent: Node3D, radius: float, height: float, offset: Vector3, material: Material) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh_instance.mesh = mesh
	mesh_instance.position = offset
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)

func _add_sphere(parent: Node3D, radius: float, offset: Vector3, material: Material) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh_instance.mesh = mesh
	mesh_instance.position = offset
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)
