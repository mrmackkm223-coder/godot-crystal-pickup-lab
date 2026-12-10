extends Node3D

const PICKUP := preload("res://pickup.tscn")
const PLAYER := preload("res://player.gd")
const HUD := preload("res://inventory.gd")
const NAMES: Array[StringName] = [&"shard", &"cluster", &"core"]
const COLORS: Array[Color] = [Color("52e9cf"), Color("ae83ff"), Color("ffbe66")]
const START := Vector3(-7.15, 0.08, -0.67)

var player: CharacterBody3D
var inventory: CanvasLayer
var pickups: Array[Node3D] = []
var _stage_props := Node3D.new()


func _ready() -> void:
	add_child(_stage_props)
	_make_world()
	_make_player()
	inventory = HUD.new()
	add_child(inventory)
	_spawn_pickups()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("reset_lab") and not event.is_echo():
		get_tree().reload_current_scene()


func _spawn_pickups() -> void:
	for i in range(NAMES.size()):
		var item := PICKUP.instantiate()
		item.name = NAMES[i].capitalize()
		item.position = Vector3(float(i - 1) * 4.25, 0.0, -0.67)
		item.item_id = NAMES[i]
		item.tint = COLORS[i]
		item.fallback_icon = _placeholder_icon(i, COLORS[i])
		item.collected.connect(inventory.add_pickup)
		add_child(item)
		pickups.append(item)
		inventory.add_slot(NAMES[i], COLORS[i], item.icon)
		_make_pedestal(item.position, COLORS[i])


func _make_world() -> void:
	var world := WorldEnvironment.new()
	world.environment = Environment.new()
	world.environment.background_mode = Environment.BG_COLOR
	world.environment.background_color = Color("10152a")
	world.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	world.environment.ambient_light_color = Color("a3b6ed")
	world.environment.ambient_light_energy = 0.56
	add_child(world)
	var key := DirectionalLight3D.new()
	key.rotation_degrees = Vector3(-54, -31, 0)
	key.light_color = Color("ffebd1")
	key.light_energy = 1.45
	key.shadow_enabled = true
	add_child(key)
	var fill := DirectionalLight3D.new()
	fill.rotation_degrees = Vector3(-34, 154, 0)
	fill.light_color = Color("708afa")
	fill.light_energy = 0.46
	add_child(fill)
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 10.75
	add_child(camera)
	camera.position = Vector3(1.15, 10.4, 13.8)
	camera.look_at(Vector3(0.22, 0.0, 0.05))
	camera.current = true

	_cylinder(_stage_props, Vector3(0, -0.86, -0.34), 4.95, 4.19, 0.78, Color("121a32"), 8, Vector3(1.85, 1, 1))
	_cylinder(_stage_props, Vector3(0, -0.47, -0.34), 4.89, 4.89, 0.09, Color("405680"), 8, Vector3(1.85, 1, 1))
	_cylinder(_stage_props, Vector3(0, -0.255, -0.34), 5.01, 4.92, 0.35, Color("293850"), 8, Vector3(1.85, 1, 1))
	for i in range(-8, 9):
		_box(_stage_props, Vector3(float(i) * 0.97, -0.059, 1.15), Vector3(0.29, 0.022, 0.045), Color("435476"))
		_box(_stage_props, Vector3(float(i) * 0.97, -0.059, -2.63), Vector3(0.29, 0.022, 0.045), Color("435476"))
	for x in [-7.4, -5.33, -2.95, 2.95, 5.33, 7.4]:
		var pillar := Vector3(x, 0.05, -3.43)
		_cylinder(_stage_props, pillar, 0.17, 0.27, 0.24, Color("566686"), 5)
		_cylinder(_stage_props, pillar + Vector3(0, 0.23, 0), 0.08, 0.17, 0.22, Color("89a8cb"), 5)
	for side in [-1.0, 1.0]:
		for i in range(6):
			var x := float(side) * (5.15 + float(i) * 0.49)
			var block := _box(_stage_props, Vector3(x, -0.04, 2.75 + 0.16 * sin(i * 2.0)), Vector3(0.31, 0.19, 0.38), Color("415371"))
			block.rotation.y = i * 0.34
	var seed_source := RandomNumberGenerator.new()
	seed_source.seed = 41
	for i in range(46):
		var dot_pos := Vector3(seed_source.randf_range(-13, 13), -1.93, seed_source.randf_range(-8, 7))
		var length := seed_source.randf_range(0.03, 0.13)
		_box(_stage_props, dot_pos, Vector3(length, 0.013, length), Color("313f62"))


func _make_pedestal(at: Vector3, tint: Color) -> void:
	_cylinder(_stage_props, at + Vector3(0, 0.015, 0), 1.1, 1.2, 0.12, Color("222a46"), 12)
	_cylinder(_stage_props, at + Vector3(0, 0.11, 0), 0.83, 0.95, 0.10, Color("3b4a66"), 12)
	var points := 14
	var radius := 0.88
	for index in range(points):
		var angle := TAU * index / points
		var marker := _box(_stage_props, at + Vector3(cos(angle) * radius, 0.093, sin(angle) * radius), Vector3(0.24, 0.032, 0.065), tint, true)
		marker.rotation.y = -angle + PI * 0.5


func _make_player() -> void:
	player = PLAYER.new()
	player.name = "Player"
	player.position = START
	player.collision_layer = 1
	player.collision_mask = 0
	var collider := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.32
	capsule.height = 1.22
	collider.position.y = 0.61
	collider.shape = capsule
	player.add_child(collider)
	var avatar := Node3D.new()
	player.avatar = avatar
	player.add_child(avatar)
	var cloak := _cylinder(avatar, Vector3(0, 0.46, 0), 0.29, 0.42, 0.65, Color("304262"), 6)
	cloak.rotation.y = PI / 6
	_cylinder(avatar, Vector3(0, 0.68, 0), 0.265, 0.34, 0.109, Color("f39f58"), 6)
	_cylinder(avatar, Vector3(0, 1.0, 0), 0.27, 0.35, 0.53, Color("e4d3b3"), 8)
	_box(avatar, Vector3(0, 1.01, 0.31), Vector3(0.46, 0.18, 0.08), Color("19213a"))
	for x in [-0.123, 0.123]:
		_box(avatar, Vector3(x, 1.01, 0.36), Vector3(0.08, 0.062, 0.025), Color("a9f5f0"), true)
		_box(avatar, Vector3(x * 1.71, 0.16, 0.085), Vector3(0.19, 0.27, 0.34), Color("152343"))
	_box(avatar, Vector3(-0.185, 0.56, -0.31), Vector3(0.23, 0.25, 0.16), Color("d58d65"))
	add_child(player)


func _placeholder_icon(kind: int, tint: Color) -> Texture2D:
	var img := Image.create_empty(80, 80, false, Image.FORMAT_RGBA8)
	for y in range(80):
		for x in range(80):
			var dx := absf(float(x - 40))
			var dy := absf(float(y - 40))
			var covered := false
			match kind:
				0: covered = dx < 18 and dy < 27
				1: covered = y >= 13 and y <= 66 and dx < (y - 13) * 0.49
				2: covered = dx * dx + dy * dy < 26.0 * 26.0
			if covered:
				img.set_pixel(x, y, tint.lightened(0.35) if x < 39 else tint)
	return ImageTexture.create_from_image(img)


func _cylinder(parent: Node3D, pos: Vector3, top: float, bottom: float, height: float, tint: Color, sides: int, stretch: Vector3 = Vector3.ONE) -> MeshInstance3D:
	var solid := CylinderMesh.new()
	solid.top_radius = top
	solid.bottom_radius = bottom
	solid.height = height
	solid.radial_segments = sides
	solid.rings = 0
	var instance := _mesh(parent, pos, solid, tint, false)
	instance.scale = stretch
	return instance


func _box(parent: Node3D, pos: Vector3, size: Vector3, tint: Color, glowing := false) -> MeshInstance3D:
	var solid := BoxMesh.new()
	solid.size = size
	return _mesh(parent, pos, solid, tint, glowing)


func _mesh(parent: Node3D, pos: Vector3, solid: PrimitiveMesh, tint: Color, glowing: bool) -> MeshInstance3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = tint
	mat.roughness = 0.8
	if glowing:
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var instance := MeshInstance3D.new()
	instance.mesh = solid
	instance.material_override = mat
	instance.position = pos
	parent.add_child(instance)
	return instance
