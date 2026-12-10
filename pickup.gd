extends Node3D

signal collected(item_id: StringName)

var item_id: StringName
var tint: Color
var fallback_icon: Texture2D
var icon: Texture2D
var using_pack := false
var animation_player: AnimationPlayer
var idle_clip: StringName
var _taken := false
var _idle_elapsed := 0.0

@onready var trigger: Area3D = $Trigger
@onready var visual: Node3D = $Visual


func _ready() -> void:
	var model_path := "res://models/%s.glb" % item_id
	var icon_path := "res://icons/%s.png" % item_id
	if ResourceLoader.exists(model_path, "PackedScene") and ResourceLoader.exists(icon_path, "Texture2D"):
		var model := (load(model_path) as PackedScene).instantiate()
		visual.add_child(model)
		model.scale = Vector3.ONE * 0.83
		animation_player = model.find_child("AnimationPlayer", true, false) as AnimationPlayer
		idle_clip = StringName("Idle_%s" % String(item_id).capitalize())
		if animation_player and animation_player.has_animation(idle_clip):
			animation_player.get_animation(idle_clip).loop_mode = Animation.LOOP_LINEAR
			animation_player.play(idle_clip)
			icon = load(icon_path) as Texture2D
			using_pack = true
		else:
			model.queue_free()
	if not using_pack:
		_add_placeholder()
		icon = fallback_icon
	trigger.body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if _taken or not body.is_in_group("player"):
		return
	_taken = true
	collected.emit(item_id)
	queue_free()


func _process(delta: float) -> void:
	if not using_pack:
		_idle_elapsed += delta
		visual.position.y = 1.25 + sin(_idle_elapsed * TAU / 4.0) * 0.14
		visual.rotation.y = _idle_elapsed * TAU / 4.0


func _add_placeholder() -> void:
	var primitive: PrimitiveMesh
	match item_id:
		&"shard":
			var box := BoxMesh.new()
			box.size = Vector3(0.55, 1.1, 0.55)
			primitive = box
		&"cluster":
			var cone := CylinderMesh.new()
			cone.top_radius = 0.0
			cone.bottom_radius = 0.58
			cone.height = 1.06
			cone.radial_segments = 5
			primitive = cone
		_:
			var ball := SphereMesh.new()
			ball.radius = 0.55
			ball.height = 1.1
			ball.radial_segments = 7
			ball.rings = 3
			primitive = ball
	var mesh := MeshInstance3D.new()
	var material := StandardMaterial3D.new()
	material.albedo_color = tint.darkened(0.4)
	material.emission_enabled = true
	material.emission = tint
	material.emission_energy_multiplier = 0.27
	mesh.mesh = primitive
	mesh.material_override = material
	visual.add_child(mesh)
