extends Node2D

# Art revision: use the corrected full-body Sasha cutouts and the dedicated bedroom background.

const WALK_SPEED := 235.0
const RUN_MULTIPLIER := 1.75
const INTERACT_RADIUS := 112.0
const FLOOR_Y := 570.0
const JUMP_HEIGHT := 92.0
const JUMP_DURATION := 0.62
const WORLD_RECT := Rect2(45, 105, 1190, 550)

const ROOMS := {
	"bedroom": {
		"exit_object": {"name":"Дверь из комнаты", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "КОМНАТА САШИ",
		"bg": "res://art/locations/bedroom.png",
		"spawn": Vector2(220, 485),
		"exit": Vector2(1085, 300),
		"next": "living_room",
		"exit_spawn": Vector2(180, 480),
		"objects": [
			{"name":"Гитара", "pos":Vector2(105, 455), "line":"Хмм... Сыграешь? — Насколько я помню, меня мама звала..."},
			{"name":"Плакаты", "pos":Vector2(330, 270), "line":"Ну… после Андрея осталось."},
			{"name":"Стол и зажигалка", "pos":Vector2(835, 430), "approach_x":755.0, "interact_radius":42.0, "line":"На нём бы убраться... О, зажигалка. Чуть не забыла.", "action":"pickup", "item":"Зажигалка"},
			{"name":"Сумка", "pos":Vector2(1080, 490), "line":"Вот она. Пора учиться!", "action":"pickup", "item":"Сумка"},
			{"name":"Компьютер", "pos":Vector2(850, 360), "approach_x":925.0, "interact_radius":42.0, "line":"Нет смысла его включать, я скоро в университет пойду."},
			{"name":"Кровать", "pos":Vector2(520, 460), "line":"Надо бы её застелить... Хотя, я потом опять её собью. Нет смысла."},
			{"name":"Аниме-фигурка", "pos":Vector2(1010, 350), "approach_x":1010.0, "interact_radius":34.0, "line":"Ты внимательно рассматриваешь фигурку на полке. На секунду кажется, что её глаза следят за тобой.", "action":"achievement"}
		]
	},
	"living_room": {
		"exit_object": {"name":"Выход из зала", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ЗАЛ",
		"bg": "res://art/locations/living_room.png",
		"spawn": Vector2(170, 480),
		"exit": Vector2(1085, 300),
		"next": "kitchen",
		"objects": [
			{"name":"Диван", "pos":Vector2(500, 450), "line":"А что это под диваном? О, сотка. Моё.", "action":"pickup", "item":"100 рублей"},
			{"name":"Телевизор", "pos":Vector2(850, 350), "line":"Экран чёрный. Даже включать не хочется."},
			{"name":"Дверь в комнату Саши", "pos":Vector2(170, 300), "line":"Моя комната. Можно вернуться и ещё раз всё проверить.", "action":"door", "target":"bedroom", "spawn":Vector2(1110, 455)}
		]
	},
	"kitchen": {
		"exit_object": {"name":"Выход из кухни", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "КУХНЯ",
		"bg": "res://art/locations/kitchen.png",
		"spawn": Vector2(180, 475),
		"exit": Vector2(1085, 300),
		"next": "entrance_hall",
		"objects": [
			{"name":"Назад в зал", "pos":Vector2(150, 300), "line":"Можно вернуться в зал.", "action":"door", "target":"living_room", "spawn":Vector2(1080, 480)},
			{"name":"Мама", "pos":Vector2(800, 360), "line":"Мама: Доча, ты чего? Саша: Ты звала. Мама: Да, точно. Тебе в университет скоро, еда на столе, можешь взять бутерброды с собой."},
			{"name":"Бутерброды", "pos":Vector2(650, 430), "line":"Стоит ли их взять? Может, съесть их сейчас?", "action":"sandwiches"}
		]
	},
	"entrance_hall": {
		"exit_object": {"name":"Выход во двор", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ПОДЪЕЗД",
		"bg": "res://art/locations/entrance_hall.png",
		"spawn": Vector2(180, 475),
		"exit": Vector2(1085, 300),
		"next": "home_yard",
		"objects": [
			{"name":"Дверь квартиры", "pos":Vector2(150, 300), "line":"Можно вернуться домой.", "action":"door", "target":"kitchen", "spawn":Vector2(1080, 475)},
			{"name":"Выход во двор", "pos":Vector2(1085, 300), "line":"На улице уже светлеет."}
		]
	},
	"street": {
		"exit_object": {"name":"Дорога к станции", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "УЛИЦА",
		"bg": "res://art/locations/street_evening.png",
		"spawn": Vector2(180, 475),
		"exit": Vector2(1085, 300),
		"next": "train_platform",
		"objects": [
			{"name":"Дорога к дому", "pos":Vector2(150, 300), "line":"Можно вернуться во двор.", "action":"door", "target":"home_yard", "spawn":Vector2(1080, 475)},
			{"name":"Дорога к станции", "pos":Vector2(1085, 300), "line":"Пора идти на электричку."}
		]
	},
	"home_yard": {
		"exit_object": {"name":"Выход со двора", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ДВОР ДОМА",
		"bg": "res://art/locations/home_yard.png",
		"spawn": Vector2(180, 470),
		"exit": Vector2(1085, 300),
		"next": "street",
		"objects": [
			{"name":"Назад в подъезд", "pos":Vector2(150, 300), "line":"Подъезд совсем рядом.", "action":"door", "target":"entrance_hall", "spawn":Vector2(1080, 475)},
			{"name":"Скамейка", "pos":Vector2(440, 455), "line":"Пустая скамейка. Утро ещё сонное."},
			{"name":"Подъезд", "pos":Vector2(1100, 300), "line":"Пора идти на электричку."}
		]
	},
	"train_platform": {
		"exit_object": {"name":"Войти в вагон", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ПЛАТФОРМА",
		"bg": "res://art/locations/train_platform.png",
		"spawn": Vector2(180, 465),
		"exit": Vector2(1085, 300),
		"next": "train_carriage",
		"objects": [
			{"name":"Расписание", "pos":Vector2(350, 310), "line":"Нужная электричка скоро подойдёт."},
			{"name":"Вагон", "pos":Vector2(1110, 300), "line":"Пора садиться."}
		]
	},
	"train_carriage": {
		"exit_object": {"name":"Выход из вагона", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ЭЛЕКТРИЧКА",
		"bg": "res://art/locations/train_carriage.png",
		"spawn": Vector2(180, 460),
		"exit": Vector2(1085, 300),
		"next": "university_courtyard",
		"objects": [
			{"name":"Окно", "pos":Vector2(380, 300), "line":"За окном проплывают знакомые улицы. Мысли снова возвращаются к Андрею."},
			{"name":"Сиденья", "pos":Vector2(760, 455), "line":"Пассажиры выглядят опустошёнными. Саша опускает голову."},
			{"name":"Выход", "pos":Vector2(1150, 300), "line":"Университет. Пора выходить."}
		]
	},
	"university_courtyard": {
		"exit_object": {"name":"Вход в университет", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "ДВОР УНИВЕРСИТЕТА",
		"bg": "res://art/locations/university_courtyard_full.png",
		"spawn": Vector2(160, 470),
		"exit": Vector2(1085, 300),
		"next": "university_hall",
		"objects": [
			{"name":"Давид и Рома", "pos":Vector2(360, 390), "line":"Давид и Рома: Привет, Саш). Рома: Чё, как? Давид: Она должна была на кружке остаться. Может быть скоро выйдет.", "portrait":"david"},
			{"name":"Кетт", "pos":Vector2(760, 370), "line":"Кетт: Что-то случилось? Нет, извини, не видели. Мы только вышли вообще.", "portrait":"kett"},
			{"name":"Вероника", "pos":Vector2(990, 390), "line":"Вероника: Люди, я где-то на улице палочку свою потеряла... Саш, не поможешь найти?", "portrait":"veronika"},
			{"name":"Потерянная палочка", "pos":Vector2(1110, 510), "line":"Похоже, это палочка Вероники. Заберу её.", "action":"pickup", "item":"Палочка Вероники"}
		]
	},
	"university_hall": {
		"exit_object": {"name":"Дальше по коридору", "pos":Vector2(1085, 300), "interact_pos":Vector2(1085, FLOOR_Y), "action":"exit"},

		"title": "УНИВЕРСИТЕТ",
		"bg": "res://art/locations/university_hall.png",
		"spawn": Vector2(160, 470),
		"exit": Vector2(1085, 300),
		"next": "",
		"objects": [
			{"name":"Дверь аудитории", "pos":Vector2(480, 300), "line":"За дверью слышны голоса студентов."},
			{"name":"Объявления", "pos":Vector2(800, 300), "line":"Расписание кружков и репетиций. Нужно поискать Эни."},
			{"name":"Музыкальный кружок", "pos":Vector2(1050, 410), "line":"Эни должна была остаться на кружке. Может, она скоро выйдет."}
		]
	}
}

const WALK_PATHS := [
	"res://art/characters/sasha_walk_01.png",
	"res://art/characters/sasha_walk_02.png",
	"res://art/characters/sasha_walk_03.png",
	"res://art/characters/sasha_walk_04.png",
	"res://art/characters/sasha_walk_05.png"
]

const BLOCKED_ZONES := {
	"bedroom": [Rect2(355, 390, 285, 100), Rect2(755, 335, 180, 95), Rect2(1060, 285, 120, 115)],
	"living_room": [Rect2(330, 385, 300, 95), Rect2(790, 320, 150, 100)],
	"kitchen": [Rect2(300, 270, 430, 100), Rect2(560, 405, 250, 85)],
	"home_yard": [Rect2(350, 425, 190, 65), Rect2(1000, 240, 150, 150)],
	"entrance_hall": [Rect2(360, 300, 240, 150), Rect2(760, 300, 170, 140)],
	"street": [Rect2(420, 400, 180, 70), Rect2(850, 390, 180, 80)],
	"train_platform": [Rect2(320, 260, 65, 130)],
	"train_carriage": [Rect2(260, 390, 240, 90), Rect2(650, 390, 250, 90)],
	"university_courtyard": [Rect2(300, 425, 180, 55), Rect2(1060, 425, 160, 55)],
	"university_hall": [Rect2(420, 260, 100, 145), Rect2(780, 260, 170, 90)]
}

var room := "bedroom"
var move_dir := Vector2.ZERO
var is_running := false
var walk_clock := 0.0
var jump_time := 0.0
var jump_active := false
var inventory: Array[String] = []
var nearby: Dictionary = {}
var player: Sprite2D
var anime_figure: Sprite2D
var background: Sprite2D
var idle_texture: Texture2D
var back_texture: Texture2D
var walk_textures: Array[Texture2D] = []
var ui: CanvasLayer
var room_label: Label
var prompt_button: Button
var inventory_panel: Panel
var inventory_text: Label
var dialogue_panel: Panel
var dialogue_speaker: Label
var dialogue_text: Label
var dialogue_portrait: TextureRect
var continue_button: Button
var take_button: Button
var leave_button: Button
var start_layer: Control
var dialogue_open := false
var pending_choice := ""
var figurine_achievement_unlocked := false

func _ready() -> void:
	_load_art()
	_create_world()
	_create_ui()
	_enter_room("bedroom")
	_show_title()

func _load_art() -> void:
	idle_texture = load("res://art/characters/sasha_front.png")
	back_texture = load("res://art/characters/sasha_back.png")
	for path in WALK_PATHS:
		var frame := load(path) as Texture2D
		if frame:
			walk_textures.append(frame)

func _create_world() -> void:
	background = Sprite2D.new()
	background.centered = true
	background.position = Vector2(640, 330)
	background.z_index = -20
	add_child(background)

	player = Sprite2D.new()
	player.texture = idle_texture
	player.scale = Vector2(0.92, 0.92)
	player.offset = Vector2(0, -138)
	player.position = Vector2(220, 485)
	player.z_index = 5
	add_child(player)

	anime_figure = Sprite2D.new()
	anime_figure.texture = load("res://art/characters/anime_figurine.png")
	anime_figure.position = Vector2(1010, 350)
	anime_figure.scale = Vector2(0.72, 0.72)
	anime_figure.z_index = 4
	anime_figure.visible = false
	add_child(anime_figure)

func _create_ui() -> void:
	ui = CanvasLayer.new()
	add_child(ui)

	var top := ColorRect.new()
	top.position = Vector2.ZERO
	top.size = Vector2(1280, 64)
	top.color = Color(0.025, 0.020, 0.035, 0.88)
	ui.add_child(top)
	room_label = _label("MUSIC AT SUNSET", Vector2(30, 13), Vector2(800, 38), 18, Color("#f0dfe4"))
	room_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.45))
	room_label.add_theme_constant_override("shadow_offset_y", 1)

	var bag := _button("СУМКА  ·  I", Vector2(1060, 10), Vector2(190, 44))
	bag.pressed.connect(_toggle_inventory)

	# Side-scrolling controls: movement stays on one floor lane.
	_add_hold_button("◀", Vector2(25, 520), Vector2(66, 54), Vector2.LEFT)
	_add_hold_button("▶", Vector2(99, 520), Vector2(66, 54), Vector2.RIGHT)
	var run_button := _button("БЕГ", Vector2(1000, 590), Vector2(115, 58))
	run_button.button_down.connect(func(): is_running = true)
	run_button.button_up.connect(func(): is_running = false)

	prompt_button = _button("E  ОСМОТРЕТЬ", Vector2(1000, 510), Vector2(240, 58))
	prompt_button.visible = false
	prompt_button.pressed.connect(_interact)

	inventory_panel = Panel.new()
	inventory_panel.position = Vector2(820, 62)
	inventory_panel.size = Vector2(420, 230)
	inventory_panel.visible = false
	_style_panel(inventory_panel)
	ui.add_child(inventory_panel)
	inventory_text = _child_label(inventory_panel, "", Vector2(20, 16), Vector2(380, 190), 17, Color("#f0e5e7"))

	dialogue_panel = Panel.new()
	dialogue_panel.position = Vector2(90, 520)
	dialogue_panel.size = Vector2(1100, 180)
	dialogue_panel.visible = false
	_style_panel(dialogue_panel)
	ui.add_child(dialogue_panel)

	dialogue_portrait = TextureRect.new()
	dialogue_portrait.position = Vector2(16, 14)
	dialogue_portrait.size = Vector2(125, 150)
	dialogue_portrait.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	dialogue_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dialogue_panel.add_child(dialogue_portrait)

	dialogue_speaker = _child_label(dialogue_panel, "", Vector2(160, 16), Vector2(680, 26), 16, Color("#d5aeb7"))
	dialogue_text = _child_label(dialogue_panel, "", Vector2(160, 52), Vector2(700, 112), 19, Color("#f0e6e8"))
	dialogue_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	continue_button = _button("ДАЛЬШЕ  ›", Vector2(900, 112), Vector2(170, 48))
	ui.remove_child(continue_button)
	dialogue_panel.add_child(continue_button)
	continue_button.pressed.connect(_close_dialogue)

	take_button = _button("ВЗЯТЬ", Vector2(900, 48), Vector2(170, 42))
	ui.remove_child(take_button)
	dialogue_panel.add_child(take_button)
	take_button.pressed.connect(func(): _choose_sandwich(true))
	leave_button = _button("ОСТАВИТЬ", Vector2(900, 100), Vector2(170, 42))
	ui.remove_child(leave_button)
	dialogue_panel.add_child(leave_button)
	leave_button.pressed.connect(func(): _choose_sandwich(false))

	_build_title()

func _build_title() -> void:
	start_layer = Control.new()
	start_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	start_layer.z_index = 30
	ui.add_child(start_layer)

	var menu_art := TextureRect.new()
	menu_art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	menu_art.texture = load("res://art/ui/main_menu_art.png") as Texture2D
	menu_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	menu_art.stretch_mode = TextureRect.STRETCH_SCALE
	start_layer.add_child(menu_art)

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.018, 0.014, 0.028, 0.56)
	start_layer.add_child(shade)

	var left_fade := ColorRect.new()
	left_fade.position = Vector2(0, 0)
	left_fade.size = Vector2(1280, 720)
	left_fade.color = Color(0.025, 0.018, 0.035, 0.34)
	start_layer.add_child(left_fade)

	var eyebrow := _child_label(start_layer, "ИНТЕРАКТИВНАЯ ИСТОРИЯ", Vector2(110, 150), Vector2(620, 28), 15, Color("#d6aeb8"))
	var title := _child_label(start_layer, "MUSIC\nAT SUNSET", Vector2(104, 190), Vector2(650, 170), 62, Color("#f5e9e9"))
	title.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.7))
	title.add_theme_constant_override("shadow_offset_x", 2)
	title.add_theme_constant_override("shadow_offset_y", 3)

	var subtitle := _child_label(start_layer, "История, которая начинается с обычного утра.", Vector2(110, 375), Vector2(590, 36), 19, Color("#dfcbd0"))
	var rule := ColorRect.new()
	rule.position = Vector2(110, 430)
	rule.size = Vector2(78, 3)
	rule.color = Color("#c58c9b")
	start_layer.add_child(rule)

	var start := _button("НАЧАТЬ ИСТОРИЮ     ›", Vector2(110, 465), Vector2(330, 64))
	start.add_theme_font_size_override("font_size", 21)
	start.add_theme_color_override("font_color", Color("#fff4f4"))
	start.pressed.connect(_start_game)

	var controls := _child_label(start_layer, "ДВИЖЕНИЕ  ← →     БЕГ  SHIFT     ВЗАИМОДЕЙСТВИЕ  E     ИНВЕНТАРЬ  I", Vector2(110, 625), Vector2(900, 28), 13, Color("#d0bdc3"))
	controls.add_theme_color_override("font_color", Color("#d0bdc3"))

func _label(text_value: String, pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text_value
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	ui.add_child(label)
	return label

func _child_label(parent: Control, text_value: String, pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text_value
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label

func _button(caption: String, pos: Vector2, size: Vector2) -> Button:
	var b := Button.new()
	b.text = caption
	b.position = pos
	b.size = size
	b.add_theme_font_size_override("font_size", 16)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#211b29")
	normal.border_color = Color("#a98291")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(8)
	var hover := normal.duplicate()
	hover.bg_color = Color("#513647")
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("pressed", hover)
	b.add_theme_color_override("font_color", Color("#f2e7e9"))
	ui.add_child(b)
	return b

func _add_hold_button(caption: String, pos: Vector2, size: Vector2, direction: Vector2) -> void:
	var b := _button(caption, pos, size)
	b.button_down.connect(func(): move_dir = direction)
	b.button_up.connect(func(): move_dir = Vector2.ZERO)

func _style_panel(panel: Panel) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#17121beF")
	style.border_color = Color("#94717d")
	style.set_border_width_all(2)
	style.set_corner_radius_all(5)
	panel.add_theme_stylebox_override("panel", style)

func _show_title() -> void:
	start_layer.visible = true
	prompt_button.visible = false

func _start_game() -> void:
	start_layer.visible = false
	_enter_room("bedroom")

func _enter_room(id: String, spawn_override: Vector2 = Vector2(-1, -1)) -> void:
	room = id
	var data: Dictionary = ROOMS[room]
	var tex := load(str(data["bg"])) as Texture2D
	if tex:
		background.texture = tex
		var cover_scale := maxf(1280.0 / tex.get_width(), 590.0 / tex.get_height())
		background.scale = Vector2.ONE * cover_scale
		background.position = Vector2(640, 330)
	var requested_spawn: Vector2 = spawn_override if spawn_override.x >= 0.0 else data["spawn"]
	player.position = Vector2(requested_spawn.x, FLOOR_Y)
	player.offset = Vector2(0, -138)
	jump_active = false
	jump_time = 0.0
	anime_figure.visible = (room == "bedroom")
	player.texture = idle_texture
	player.flip_h = false
	room_label.text = "MUSIC AT SUNSET   /   " + str(data["title"])
	nearby.clear()
	prompt_button.visible = false
	_update_inventory()

func _process(delta: float) -> void:
	if start_layer.visible or dialogue_open:
		return
	var horizontal := move_dir.x
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		horizontal -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		horizontal += 1.0
	horizontal = clampf(horizontal, -1.0, 1.0)
	var speed := WALK_SPEED * (RUN_MULTIPLIER if is_running or Input.is_key_pressed(KEY_SHIFT) else 1.0)
	if absf(horizontal) > 0.05:
		var candidate := _clamp_player_position(Vector2(player.position.x + horizontal * speed * delta, FLOOR_Y))
		if not _is_blocked(candidate):
			player.position.x = candidate.x
		walk_clock += delta
		if walk_textures.size() > 0:
			player.texture = walk_textures[int(walk_clock * 9.0) % walk_textures.size()]
		player.flip_h = horizontal < 0.0
	else:
		player.texture = idle_texture
	# Jump is a visual hop only: the collision body remains on the floor,
	# so Sasha cannot use a jump to pass through walls or furniture.
	if jump_active:
		jump_time += delta
		var progress := clampf(jump_time / JUMP_DURATION, 0.0, 1.0)
		player.offset.y = -138.0 - sin(progress * PI) * JUMP_HEIGHT
		if progress >= 1.0:
			jump_active = false
			player.offset.y = -138.0
	player.position.y = FLOOR_Y
	player.z_index = 5
	_update_nearby()

func _jump() -> void:
	if start_layer.visible or dialogue_open or jump_active:
		return
	jump_active = true
	jump_time = 0.0


func _clamp_player_position(point: Vector2) -> Vector2:
	# Keep the entire visible character on-screen, not merely its feet/pivot.
	var half := Vector2(30, 95)
	if player.texture:
		half = player.texture.get_size() * player.scale.abs() * 0.5
	var offset := player.offset * player.scale
	var left_limit := WORLD_RECT.position.x + half.x - offset.x + 8.0
	var right_limit := WORLD_RECT.end.x - half.x - offset.x - 8.0
	var top_limit := FLOOR_Y
	var bottom_limit := FLOOR_Y
	return Vector2(
		clampf(point.x, left_limit, right_limit),
		clampf(point.y, top_limit, bottom_limit)
	)

func _is_blocked(point: Vector2) -> bool:
	for zone in BLOCKED_ZONES.get(room, []):
		if zone.has_point(point):
			return true
	return false

func _update_nearby() -> void:
	# Every hotspot is attached to the actual artwork coordinate in ROOMS.
	# Sasha walks on one floor lane, so activation uses horizontal proximity
	# to that object's x coordinate, while the prompt is drawn at its y.
	var best: Dictionary = {}
	var best_distance := INF
	var candidates: Array = ROOMS[room].get("objects", []).duplicate()
	var exit_object: Dictionary = ROOMS[room].get("exit_object", {})
	if not exit_object.is_empty():
		candidates.append(exit_object)
	for obj in candidates:
		var artwork_pos: Vector2 = obj["pos"]
		var radius: float = float(obj.get("interact_radius", 76.0))
		var approach_x: float = float(obj.get("approach_x", artwork_pos.x))
		var dx: float = absf(player.position.x - approach_x)
		if dx <= radius and dx <= best_distance:
			best = obj
			best_distance = dx
	nearby = best
	prompt_button.visible = not nearby.is_empty()
	if not nearby.is_empty():
		prompt_button.text = "E  " + str(nearby["name"])
		var artwork_pos: Vector2 = nearby["pos"]
		# Keep the action label next to the pictured object, not at a fixed HUD point.
		var px := clampf(artwork_pos.x - prompt_button.size.x * 0.5, 12.0, 1028.0)
		var py := clampf(artwork_pos.y - prompt_button.size.y - 12.0, 64.0, 640.0)
		prompt_button.position = Vector2(px, py)

func _interact() -> void:
	if nearby.is_empty():
		return
	var obj := nearby
	if obj.get("action", "") == "door":
		var destination := str(obj["target"])
		_enter_room(destination, obj.get("spawn", ROOMS[destination]["spawn"]))
		return
	if obj.get("action", "") == "exit":
		var next_room := str(ROOMS[room]["next"])
		if next_room == "" or not ROOMS.has(next_room):
			_show_dialogue("САША", "На этом заканчивается демонстрационный фрагмент первой главы.", "sasha")
		else:
			var arrival: Vector2 = ROOMS[room].get("exit_spawn", ROOMS[next_room]["spawn"])
			_enter_room(next_room, arrival)
		return
	if obj.get("action", "") == "achievement":
		if not figurine_achievement_unlocked:
			figurine_achievement_unlocked = true
			_show_dialogue("ДОСТИЖЕНИЕ ПОЛУЧЕНО", "ФИГУРОЧНОСТЬ\nТы нашла аниме-фигурку в комнате Саши. Иногда маленькие странности запоминаются сильнее больших событий.", "sasha")
		else:
			_show_dialogue("САША", "Знакомая фигурка. Кажется, я уже изучила её со всех сторон.", "sasha")
		return
	if obj.get("action", "") == "sandwiches":
		pending_choice = "sandwiches"
		_show_dialogue("САША", str(obj["line"]), "sasha")
		continue_button.visible = false
		take_button.visible = true
		leave_button.visible = true
		return
	if obj.get("action", "") == "pickup":
		var item_name := str(obj.get("item", obj["name"]))
		if not inventory.has(item_name):
			inventory.append(item_name)
			_update_inventory()
			_show_dialogue("САША", "Получено: " + item_name + ". " + str(obj["line"]), "sasha")
		else:
			_show_dialogue("САША", "Я уже подобрала это.", "sasha")
		return
	if obj["name"] == "Вероника" and inventory.has("Палочка Вероники"):
		inventory.erase("Палочка Вероники")
		_update_inventory()
		_show_dialogue("ВЕРОНИКА", "БОЖЕ! СПАСИБО ТЕБЕ ОГРОМНОЕ! Я НЕ ОСТАНУСЬ В ДОЛГУ!", "veronika")
		return
	var portrait := str(obj.get("portrait", "sasha"))
	_show_dialogue(str(obj["name"]).to_upper(), str(obj["line"]), portrait)

func _show_dialogue(who: String, words: String, portrait: String) -> void:
	dialogue_open = true
	dialogue_panel.visible = true
	dialogue_speaker.text = who
	dialogue_text.text = words
	take_button.visible = false
	leave_button.visible = false
	continue_button.visible = true
	var portrait_path := "res://art/characters/sasha_portrait.png"
	if portrait == "kett":
		portrait_path = "res://art/characters/kett_female_portrait.png"
	elif portrait == "veronika":
		portrait_path = "res://art/characters/veronika_portrait.png"
	elif portrait == "david":
		portrait_path = "res://art/characters/david_portrait.png"
	elif portrait == "roma":
		portrait_path = "res://art/characters/roma_portrait.png"
	var tex := load(portrait_path) as Texture2D
	if tex:
		dialogue_portrait.texture = tex
	else:
		dialogue_portrait.texture = load("res://art/characters/sasha_portrait.png")

func _close_dialogue() -> void:
	dialogue_open = false
	dialogue_panel.visible = false
	pending_choice = ""

func _choose_sandwich(take_it: bool) -> void:
	if take_it and not inventory.has("Бутерброды"):
		inventory.append("Бутерброды")
		_show_dialogue("САША", "Забрала бутерброды. Можно идти.", "sasha")
	else:
		_show_dialogue("САША", "Ладно, оставлю их здесь.", "sasha")
	_update_inventory()

func _toggle_inventory() -> void:
	inventory_panel.visible = not inventory_panel.visible
	inventory_text.visible = inventory_panel.visible
	_update_inventory()

func _update_inventory() -> void:
	if inventory_text == null:
		return
	var lines := "ИНВЕНТАРЬ\n\n"
	if inventory.is_empty():
		lines += "Пока пусто"
	else:
		for item in inventory:
			lines += "•  " + item + "\n"
	inventory_text.text = lines

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE and not dialogue_open:
			_jump()
		elif event.keycode == KEY_E and not dialogue_open:
			_interact()
		elif event.keycode == KEY_I:
			_toggle_inventory()
