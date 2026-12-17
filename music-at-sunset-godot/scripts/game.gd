extends Node2D

const VIEW := Vector2(1280, 720)
const SPEED := 250.0
const INTERACT_DISTANCE := 145.0

const ROOM_DATA := {
	"bedroom": {
		"title": "КОМНАТА САШИ",
		"background": "res://art/locations/bedroom.png",
		"intro": ["...Что за хрень?", "Голова раскалывается. Надо собраться и выйти из комнаты.", "Сначала можно осмотреться. Может, я что-нибудь забыла."],
		"next": "hall",
		"objects": [
			{"name":"Гитара", "x":115.0, "line":"Гитара на месте. Хоть что-то в этом доме стабильно."},
			{"name":"Плакаты", "x":340.0, "line":"Метал, хорроры... После Андрея я так и не смогла их снять."},
			{"name":"Кровать", "x":520.0, "line":"Надо бы застелить. Хотя какой смысл, если я скоро вернусь?"},
			{"name":"Компьютер", "x":800.0, "line":"Не сейчас. Я и так опаздываю."},
			{"name":"Фигурки", "x":1040.0, "line":"Эта фигурка была и его любимой. Чёрт. Почему я до сих пор об этом думаю?"}
		]
	},
	"hall": {
		"title": "ЗАЛ",
		"background": "res://art/locations/hall.png",
		"intro": ["В зале тихо. Из кухни доносится привычный шум."],
		"next": "kitchen",
		"objects": [{"name":"Дверь", "x":960.0, "line":"Кухня там. Пора идти."}]
	},
	"kitchen": {
		"title": "КУХНЯ",
		"background": "res://art/locations/kitchen.png",
		"intro": ["Мама возится с завтраком.", "— Саш, ты хоть поешь перед университетом.", "На столе лежат бутерброды. Стоит взять пару с собой."],
		"next": "street",
		"objects": [{"name":"Бутерброды", "x":810.0, "line":"Заберу с собой. Спасибо, мам."}]
	},
	"street": {
		"title": "У ДОМА",
		"background": "res://art/locations/street.png",
		"intro": ["На улице прохладно. Город ещё толком не проснулся.", "Нужно добраться до университета. Там можно поискать знакомых Андрея.", "На этом заканчивается короткая демонстрационная сцена."],
		"next": ""
	}
}

const WALK_PATHS := [
	"res://art/characters/sasha_walk_01.png",
	"res://art/characters/sasha_walk_02.png",
	"res://art/characters/sasha_walk_03.png",
	"res://art/characters/sasha_walk_04.png",
	"res://art/characters/sasha_walk_05.png"
]

var room := "bedroom"
var player_x := 590.0
var move_axis := 0.0
var walk_time := 0.0
var inventory: Array[String] = []
var current_lines: Array[String] = []
var line_index := 0
var current_nearby: Dictionary = {}
var inspected: Dictionary = {}
var ended := false

var bg: Sprite2D
var player: Sprite2D
var walk_textures: Array[Texture2D] = []
var idle_texture: Texture2D
var ui: CanvasLayer
var room_title: Label
var speaker: Label
var dialogue: Label
var inventory_label: Label
var interact_button: Button
var inventory_panel: Panel
var start_layer: Control
var dialogue_layer: Control

func _ready() -> void:
	_load_art()
	_build_world()
	_build_interface()
	_show_title()
	_enter_room("bedroom", true)

func _load_art() -> void:
	idle_texture = load("res://art/characters/sasha_front.png")
	for path in WALK_PATHS:
		var texture := load(path) as Texture2D
		if texture:
			walk_textures.append(texture)

func _build_world() -> void:
	bg = Sprite2D.new()
	bg.position = Vector2(640, 335)
	bg.centered = true
	bg.z_index = -10
	add_child(bg)

	player = Sprite2D.new()
	player.texture = idle_texture
	player.position = Vector2(player_x, 500)
	player.scale = Vector2(0.82, 0.82)
	player.z_index = 4
	add_child(player)

func _build_interface() -> void:
	ui = CanvasLayer.new()
	add_child(ui)

	var top := ColorRect.new()
	top.position = Vector2(0, 0)
	top.size = Vector2(1280, 58)
	top.color = Color(0.055, 0.045, 0.065, 0.92)
	ui.add_child(top)

	room_title = _make_label(Vector2(28, 12), Vector2(720, 34), 19, Color("#dfc7c1"))
	var bag := _make_button("ИНВЕНТАРЬ", Vector2(1060, 8), Vector2(190, 42))
	bag.pressed.connect(_toggle_inventory)

	var bottom := ColorRect.new()
	bottom.position = Vector2(0, 570)
	bottom.size = Vector2(1280, 150)
	bottom.color = Color(0.045, 0.04, 0.055, 0.96)
	ui.add_child(bottom)

	var portrait := TextureRect.new()
	portrait.texture = load("res://art/characters/sasha_portrait.png")
	portrait.position = Vector2(24, 582)
	portrait.size = Vector2(112, 126)
	portrait.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ui.add_child(portrait)

	speaker = _make_label(Vector2(158, 584), Vector2(700, 24), 16, Color("#d6b38d"))
	dialogue = _make_label(Vector2(158, 615), Vector2(850, 78), 22, Color("#f0e7e5"))
	dialogue.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	var next := _make_button("ДАЛЕЕ  ›", Vector2(1055, 632), Vector2(190, 54))
	next.pressed.connect(_advance)

	var left := _make_button("◀", Vector2(28, 480), Vector2(78, 64))
	left.button_down.connect(func(): move_axis = -1.0)
	left.button_up.connect(func(): move_axis = 0.0)
	var right := _make_button("▶", Vector2(116, 480), Vector2(78, 64))
	right.button_down.connect(func(): move_axis = 1.0)
	right.button_up.connect(func(): move_axis = 0.0)

	interact_button = _make_button("ОСМОТРЕТЬ", Vector2(990, 480), Vector2(240, 58))
	interact_button.visible = false
	interact_button.pressed.connect(_interact_nearby)

	inventory_panel = Panel.new()
	inventory_panel.position = Vector2(820, 62)
	inventory_panel.size = Vector2(430, 220)
	inventory_panel.visible = false
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#17131def")
	panel_style.border_color = Color("#9a7880")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(5)
	inventory_panel.add_theme_stylebox_override("panel", panel_style)
	ui.add_child(inventory_panel)

	_build_title_layer()

func _build_title_layer() -> void:
	start_layer = Control.new()
	start_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	start_layer.z_index = 20
	ui.add_child(start_layer)

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.025, 0.02, 0.035, 0.82)
	start_layer.add_child(shade)

	var title := _make_layer_label(start_layer, Vector2(0, 190), Vector2(1280, 90), 58, Color("#eee1df"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.text = "MUSIC AT SUNSET"

	var sub := _make_layer_label(start_layer, Vector2(0, 286), Vector2(1280, 42), 18, Color("#c29aa4"))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.text = "ИСТОРИЯ, КОТОРУЮ НЕ ХОЧЕТСЯ ВСПОМИНАТЬ"

	var start := _make_button("НАЧАТЬ ИСТОРИЮ", Vector2(470, 410), Vector2(340, 70))
	start.add_theme_font_size_override("font_size", 23)
	start.pressed.connect(_start_game)
	ui.remove_child(start)
	start_layer.add_child(start)

	var note := _make_layer_label(start_layer, Vector2(0, 510), Vector2(1280, 32), 14, Color("#b5a2a5"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.text = "ДЕМО • ПЕРВАЯ ГЛАВА"

func _make_label(pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	ui.add_child(label)
	return label

func _make_layer_label(parent: Control, pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label

func _make_button(caption: String, pos: Vector2, size: Vector2) -> Button:
	var button := Button.new()
	button.text = caption
	button.position = pos
	button.size = size
	button.add_theme_font_size_override("font_size", 17)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#352735")
	normal.border_color = Color("#a17b83")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(4)
	var hover := normal.duplicate()
	hover.bg_color = Color("#654455")
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_color_override("font_color", Color("#f0e7e5"))
	return button

func _show_title() -> void:
	start_layer.visible = true
	interact_button.visible = false
	_set_dialogue("САША", "Иногда прошлое возвращается не вовремя.")

func _start_game() -> void:
	start_layer.visible = false
	_enter_room("bedroom", true)

func _enter_room(room_id: String, reset_position: bool = false) -> void:
	room = room_id
	ended = false
	var data: Dictionary = ROOM_DATA[room]
	var texture := load(str(data["background"])) as Texture2D
	if texture:
		bg.texture = texture
		bg.scale = Vector2(1280.0 / texture.get_width(), 520.0 / texture.get_height())
		bg.position = Vector2(640, 310)
	if reset_position:
		player_x = 575.0
	player.position = Vector2(player_x, 500)
	player.texture = idle_texture
	room_title.text = "MUSIC AT SUNSET   /   " + str(data["title"])
	_set_lines(data["intro"])
	current_nearby.clear()
	interact_button.visible = false
	_refresh_inventory()

func _set_lines(lines: Array) -> void:
	current_lines.clear()
	for line in lines:
		current_lines.append(str(line))
	line_index = 0
	if current_lines.size() > 0:
		_set_dialogue("САША", current_lines[0])

func _set_dialogue(who: String, text: String) -> void:
	speaker.text = who
	dialogue.text = text

func _advance() -> void:
	if start_layer.visible:
		return
	if line_index < current_lines.size() - 1:
		line_index += 1
		_set_dialogue("САША", current_lines[line_index])
		return
	var next_room := str(ROOM_DATA[room].get("next", ""))
	if next_room == "":
		ended = true
		_set_dialogue("САША", "Конец демонстрационного фрагмента. Спасибо, что сыграли.")
		return
	_enter_room(next_room, true)

func _process(delta: float) -> void:
	if start_layer.visible or ended:
		return
	var axis := move_axis
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		axis -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		axis += 1.0
	axis = clampf(axis, -1.0, 1.0)
	if axis != 0.0:
		player_x = clampf(player_x + axis * SPEED * delta, 45.0, 1235.0)
		walk_time += delta
		if walk_textures.size() > 0:
			var frame := int(walk_time / 0.12) % walk_textures.size()
			player.texture = walk_textures[frame]
		player.flip_h = axis < 0.0
	else:
		player.texture = idle_texture
	player.position.x = player_x
	_update_nearby()

func _update_nearby() -> void:
	var nearest: Dictionary = {}
	var nearest_distance := INTERACT_DISTANCE + 1.0
	var objects: Array = ROOM_DATA[room].get("objects", [])
	for object in objects:
		var distance: float = absf(player_x - float(object["x"]))
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = object
	current_nearby = nearest if nearest_distance <= INTERACT_DISTANCE else {}
	interact_button.visible = not current_nearby.is_empty()
	if not current_nearby.is_empty():
		interact_button.text = "ОСМОТРЕТЬ: " + str(current_nearby["name"])

func _interact_nearby() -> void:
	if current_nearby.is_empty():
		_set_dialogue("САША", "Нужно подойти ближе.")
		return
	var object_name := str(current_nearby["name"])
	_set_dialogue("САША", str(current_nearby["line"]))
	if object_name == "Бутерброды" and not inventory.has("Бутерброды"):
		inventory.append("Бутерброды")
		_set_dialogue("САША", "Забрала бутерброды. Мама будет спокойнее.")
	_refresh_inventory()
	inspected[room + ":" + object_name] = true

func _toggle_inventory() -> void:
	inventory_panel.visible = not inventory_panel.visible
	_refresh_inventory()

func _refresh_inventory() -> void:
	if inventory_panel == null:
		return
	for child in inventory_panel.get_children():
		child.queue_free()
	var heading := Label.new()
	heading.text = "ИНВЕНТАРЬ"
	heading.position = Vector2(16, 10)
	heading.add_theme_color_override("font_color", Color("#e0c49d"))
	inventory_panel.add_child(heading)
	var items: Array = inventory if inventory.size() > 0 else ["Пока пусто"]
	for i in range(items.size()):
		var item := Label.new()
		item.text = "•  " + str(items[i])
		item.position = Vector2(20, 48 + i * 30)
		item.add_theme_color_override("font_color", Color("#eee4e1"))
		inventory_panel.add_child(item)
