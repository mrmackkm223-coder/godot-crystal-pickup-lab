extends CanvasLayer

var counts: Dictionary[StringName, int] = {}
var icons: Dictionary[StringName, Texture2D] = {}
var slots: Dictionary[StringName, Panel] = {}
var count_labels: Dictionary[StringName, Label] = {}
var colors: Dictionary[StringName, Color] = {}
var event_label: Label
var event_tween: Tween
var _ui: Control


func _ready() -> void:
	_ui = Control.new()
	_ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_ui)
	_label(_ui, "CRYSTAL PICKUP LAB", Vector2(57, 46), Vector2(600, 50), 31, Color("f1f5ff"))
	_label(_ui, "WASD / ARROWS  ·  MOVE      R  ·  RESET", Vector2(59, 93), Vector2(650, 34), 18, Color("b0c1e6"))
	_panel(_ui, Vector2(1005, 42), Vector2(535, 139), Color("141f36"), Color("435775"))
	_label(_ui, "INVENTORY", Vector2(1028, 55), Vector2(470, 28), 19, Color("d3def4"))
	event_label = _label(_ui, "", Vector2(555, 768), Vector2(490, 66), 37, Color.WHITE)
	event_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	event_label.add_theme_color_override("font_outline_color", Color("101629"))
	event_label.add_theme_constant_override("outline_size", 13)

func add_slot(item_id: StringName, tint: Color, icon: Texture2D) -> void:
	var pos := Vector2(1028 + counts.size() * 161, 86)
	var slot := _panel(_ui, pos, Vector2(148, 72), Color("1e2a43"), Color("3b4c67"))
	var picture := TextureRect.new()
	picture.position = Vector2(6, 9)
	picture.size = Vector2(52, 53)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	picture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	picture.texture = icon
	slot.add_child(picture)
	_label(slot, String(item_id).capitalize(), Vector2(61, 9), Vector2(85, 22), 18, Color("e8eefb"))
	count_labels[item_id] = _label(slot, "0", Vector2(62, 32), Vector2(73, 34), 32, tint)
	counts[item_id] = 0
	icons[item_id] = icon
	slots[item_id] = slot
	colors[item_id] = tint

func add_pickup(item_id: StringName) -> void:
	counts[item_id] += 1
	count_labels[item_id].text = str(counts[item_id])
	var tint := colors[item_id]
	slots[item_id].add_theme_stylebox_override("panel", _style(tint.darkened(0.78), tint))
	if event_tween and event_tween.is_running():
		event_tween.kill()
	event_label.text = "+1  %s" % String(item_id).capitalize()
	event_label.add_theme_color_override("font_color", tint)
	event_label.modulate.a = 1.0
	event_tween = create_tween()
	event_tween.tween_interval(0.92)
	event_tween.tween_property(event_label, "modulate:a", 0.0, 0.48)

func _label(parent: Control, value: String, at: Vector2, dimensions: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.position = at
	label.size = dimensions
	label.text = value
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(label)
	return label

func _panel(parent: Control, at: Vector2, dimensions: Vector2, background: Color, border: Color) -> Panel:
	var panel := Panel.new()
	panel.position = at
	panel.size = dimensions
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_theme_stylebox_override("panel", _style(background, border))
	parent.add_child(panel)
	return panel

func _style(background: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background
	style.border_color = border
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	return style
