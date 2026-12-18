extends Node2D

const MOVE_SPEED := 245.0
const INTERACT_RADIUS := 112.0
const WALK_MIN := Vector2(48, 350)
const WALK_MAX := Vector2(1232, 548)

const ROOMS := {
	"bedroom": {
		"title": "КОМНАТА САШИ",
		"background": "res://art/locations/bedroom_exploration.jpg",
		"spawn": Vector2(640, 500),
		"exit": "living_room",
		"objects": [
			{"id":"guitar","name":"Гитара","pos":Vector2(185,475),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Хмм..."},{"speaker":"Голос","text":"Сыграешь?"},{"speaker":"Саша","text":"Насколько я помню, меня мама звала..."}]},
			{"id":"posters","name":"Плакаты","pos":Vector2(350,365),"portrait":"sasha","lines":[{"speaker":"Голос","text":"Зачем они тебе?"},{"speaker":"Саша","text":"Ну... Наверное, чтобы не забыть, что слушаю и смотрела."},{"speaker":"Голос","text":"Ты же аниме смотришь и вокалоидов слушаешь. Зачем тебе плакаты с метал-группами и хоррор-фильмами?"},{"speaker":"Саша","text":"Ну… после Андрея осталось."}]},
			{"id":"desk","name":"Стол и зажигалка","pos":Vector2(870,470),"portrait":"sasha","item":"Зажигалка","lines":[{"speaker":"Саша","text":"На столе бардак. Надо бы убраться..."},{"speaker":"Саша","text":"О, зажигалка. Чуть не забыла."}]},
			{"id":"computer","name":"Компьютер","pos":Vector2(1000,465),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Нет смысла его включать, я скоро в университет пойду."}]},
			{"id":"bed","name":"Кровать","pos":Vector2(525,485),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Надо бы её застелить... Хотя, я потом опять её собью. Нет смысла."}]},
			{"id":"figures","name":"Фигурки","pos":Vector2(700,400),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Фигурочность!!!"},{"speaker":"Голос","text":"Помнишь?"},{"speaker":"Саша","text":"Что именно?"},{"speaker":"Голос","text":"Это было не только твоё любимое аниме. Его же любил Андрей."},{"speaker":"Саша","text":"Да. И?"},{"speaker":"Голос","text":"Не хочешь выкинуть её?"},{"speaker":"Саша","text":"Всё у тебя нормально?!"},{"speaker":"Голос","text":"Задай этот вопрос себе."}]},
			{"id":"bag","name":"Сумка","pos":Vector2(1120,510),"portrait":"sasha","item":"Сумка","lines":[{"speaker":"Саша","text":"Вот она. Пора учиться!"}]},
			{"id":"exit","name":"Выйти в зал","pos":Vector2(1210,430),"portrait":"sasha","next_room":"living_room","lines":[{"speaker":"Саша","text":"Ладно, сначала к маме на кухню."}]}
		]
	},
	"living_room": {
		"title": "ЗАЛ",
		"background": "res://art/locations/living_room.jpg",
		"spawn": Vector2(90,500),
		"exit": "kitchen",
		"objects": [
			{"id":"books","name":"Стеллаж с книгами","pos":Vector2(260,405),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Видимо, я в отца пошла. Он не любит электронный формат."},{"speaker":"Голос","text":"Я тоже не особо по такому формату. Предпочитаю запах книг. Да и они лучше воспринимаются."}]},
			{"id":"tv","name":"Телевизор","pos":Vector2(890,450),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Каждый день включён. Единственный перерыв, который он получает, пока папа спит или уходит на работу."}]},
			{"id":"sofa","name":"Диван","pos":Vector2(610,485),"portrait":"sasha","item":"100 рублей","lines":[{"speaker":"Саша","text":"Тоже не заправлена..."},{"speaker":"Саша","text":"А что это под диваном?"},{"speaker":"Саша","text":"О, сотка. Моё."}]},
			{"id":"exit","name":"На кухню","pos":Vector2(1200,440),"portrait":"sasha","next_room":"kitchen","lines":[{"speaker":"Саша","text":"Мама, кажется, на кухне."}]}
		]
	},
	"kitchen": {
		"title": "КУХНЯ",
		"background": "res://art/locations/kitchen_exploration.jpg",
		"spawn": Vector2(100,500),
		"exit": "hallway",
		"objects": [
			{"id":"fridge","name":"Холодильник","pos":Vector2(260,460),"portrait":"sasha","lines":[{"speaker":"Саша","text":"Если так задуматься, он всегда забит едой. Только я её чаще всего не ем."}]},
			{"id":"table","name":"Бутерброды","pos":Vector2(850,465),"portrait":"sasha","item":"Бутерброды","lines":[{"speaker":"Саша","text":"На столе лежат бутерброды. По-моему, они мои. Надо спросить у мамы."},{"speaker":"Мама","text":"Доча, ты чего?"},{"speaker":"Саша","text":"Ты звала."},{"speaker":"Мама","text":"Да, точно. Тебе в университет скоро, еда на столе, можешь взять бутерброды с собой."},{"speaker":"Саша","text":"Времени сейчас нет, поэтому я их возьму."},{"speaker":"Мама","text":"Да, конечно, возьми."}]},
			{"id":"mom","name":"Мама","pos":Vector2(1070,430),"portrait":"sasha","lines":[{"speaker":"Мама","text":"Доча, ты чего?"},{"speaker":"Саша","text":"Ты звала?"},{"speaker":"Мама","text":"Да, точно. Тебе в университет скоро. Еда на столе, можешь взять бутерброды с собой."}]},
			{"id":"exit","name":"В коридор","pos":Vector2(1200,445),"portrait":"sasha","next_room":"hallway","lines":[{"speaker":"Саша","text":"Надо забрать сумку и выходить."}]}
		]
	},
	"hallway": {
		"title": "ПРИХОЖАЯ",
		"background": "res://art/locations/hallway.jpg",
		"spawn": Vector2(120,500),
		"exit": "courtyard",
		"objects": [
			{"id":"door","name":"Входная дверь","pos":Vector2(1080,470),"portrait":"sasha","next_room":"courtyard","lines":[{"speaker":"Саша","text":"Телефон, ключи, сумка... Кажется, всё."},{"speaker":"Саша","text":"Пора на электричку."}]}
		]
	},
	"courtyard": {
		"title": "УНИВЕРСИТЕТ — ДВОР",
		"background": "res://art/locations/courtyard.jpg",
		"spawn": Vector2(110,500),
		"exit": "",
		"objects": [
			{"id":"band","name":"Кетт и музыканты","pos":Vector2(330,445),"portrait":"kett","lines":[{"speaker":"Саша","text":"Привет, народ!"},{"speaker":"Все","text":"Дарова!"},{"speaker":"Кетт","text":"Что-то случилось?"},{"speaker":"Саша","text":"Не видели Эни?"},{"speaker":"Кетт","text":"Нет, извини, не видели. Мы только вышли вообще."},{"speaker":"Эдик","text":"Кстати, всё ещё не хочешь к нам в группу?"},{"speaker":"Саша","text":"Не, откажусь. Своя есть."}]},
			{"id":"veronika","name":"Вероника","pos":Vector2(565,445),"portrait":"veronika","lines":[{"speaker":"Вероника","text":"Люди, я где-то на улице палочку свою потеряла..."},{"speaker":"Эдик","text":"Вот ты лошара!"},{"speaker":"Кетт","text":"Да новую купишь..."},{"speaker":"Вероника","text":"Нет! Я без неё не могу! На ней нам лично расписывались сами LOBOTOMY CORE!"},{"speaker":"Вероника","text":"Саш, не поможешь найти? Мы за это время попробуем Эни найти."},{"speaker":"Саша","text":"Хорошо. Я поищу."}]},
			{"id":"david_roma","name":"Давид и Рома","pos":Vector2(1030,445),"portrait":"david","lines":[{"speaker":"Давид и Рома","text":"Привет, Саш)"},{"speaker":"Саша","text":"Привет."},{"speaker":"Рома","text":"Чё, как?"},{"speaker":"Саша","text":"Не видели Эни?"},{"speaker":"Давид","text":"Она должна была на кружке остаться. Может быть, скоро выйдет."},{"speaker":"Рома","text":"Мы вообще думали, что Андрей заболел. Ходили к нему, но нам никто не открыл."},{"speaker":"Давид","text":"Ты тоже не в курсе, где он..."},{"speaker":"Саша","text":"Ладно, если что-то будет известно, говорите мне или Эни."}]},
			{"id":"rina","name":"Рина","pos":Vector2(790,480),"portrait":"rina","lines":[{"speaker":"Рина","text":"Мд-э. Бывают же ситуации."},{"speaker":"Саша","text":"И не говори."},{"speaker":"Рина","text":"Не столь. Какими судьбами?"},{"speaker":"Саша","text":"Не видела Эни?"},{"speaker":"Рина","text":"Эни уходила в сторону музкружка. Может, к Нике заскочила."},{"speaker":"Саша","text":"Оу. Ясненько. Спасибо."}]},
			{"id":"wand","name":"Потерянная палочка","pos":Vector2(1170,520),"portrait":"sasha","item":"Палочка Вероники","lines":[{"speaker":"Саша","text":"Похоже, это та самая палочка Вероники. Заберу её."}]}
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

var room_id := "bedroom"
var player: Sprite2D
var background: Sprite2D
var idle_front: Texture2D
var idle_back: Texture2D
var walk_frames: Array[Texture2D] = []
var portraits: Dictionary = {}
var move_vector := Vector2.ZERO
var click_target := Vector2(-1, -1)
var walk_clock := 0.0
var inventory: Array[String] = []
var current_object: Dictionary = {}
var dialogue_lines: Array = []
var dialogue_index := 0
var dialogue_open := false
var menu_open := true
var completed := false

var ui_layer: CanvasLayer
var ui_root: Control
var room_label: Label
var hint_label: Label
var interact_button: Button
var inventory_button: Button
var inventory_panel: Panel
var inventory_text: Label
var dialogue_panel: Panel
var dialogue_portrait: TextureRect
var speaker_label: Label
var dialogue_text: Label
var continue_button: Button
var menu_layer: Control

func _ready() -> void:
	_load_art()
	_build_world()
	_build_ui()
	_enter_room("bedroom")
	_show_menu()

func _load_art() -> void:
	idle_front = load("res://art/characters/sasha_front.png")
	idle_back = load("res://art/characters/sasha_back.png")
	for path in WALK_PATHS:
		var texture := load(path) as Texture2D
		if texture:
			walk_frames.append(texture)
	portraits = {
		"sasha": load("res://art/characters/sasha_portrait.png"),
		"kett": load("res://art/characters/kett_female_concept.jpg"),
		"veronika": load("res://art/characters/veronika_portrait_concept.jpg"),
		"david": load("res://art/characters/david_portrait_concept.jpg"),
		"rina": load("res://art/characters/eni_portrait_concept.jpg")
	}

func _build_world() -> void:
	background = Sprite2D.new()
	background.centered = true
	background.position = Vector2(640, 360)
	background.z_index = -50
	add_child(background)

	player = Sprite2D.new()
	player.texture = idle_front
	player.position = Vector2(640, 500)
	player.scale = Vector2(0.66, 0.66)
	player.z_index = 20
	add_child(player)

func _build_ui() -> void:
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)
	ui_root = Control.new()
	ui_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(ui_root)

	var top := ColorRect.new()
	top.position = Vector2(0, 0)
	top.size = Vector2(1280, 54)
	top.color = Color(0.035, 0.03, 0.045, 0.86)
	ui_root.add_child(top)

	room_label = _label(ui_root, Vector2(26, 10), Vector2(820, 34), 19, Color("#ead9dc"))
	inventory_button = _button(ui_root, "ИНВЕНТАРЬ", Vector2(1080, 7), Vector2(174, 40))
	inventory_button.pressed.connect(_toggle_inventory)

	hint_label = _label(ui_root, Vector2(360, 60), Vector2(560, 28), 15, Color("#d8c0c5"))
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	# Mobile D-pad: hold an arrow to walk around the room in four directions.
	_add_move_button("◀", Vector2(28, 474), Vector2(66, 58), Vector2.LEFT)
	_add_move_button("▶", Vector2(164, 474), Vector2(66, 58), Vector2.RIGHT)
	_add_move_button("▲", Vector2(96, 410), Vector2(66, 58), Vector2.UP)
	_add_move_button("▼", Vector2(96, 538), Vector2(66, 46), Vector2.DOWN)

	interact_button = _button(ui_root, "ОСМОТРЕТЬ", Vector2(1000, 478), Vector2(242, 60))
	interact_button.visible = false
	interact_button.pressed.connect(_interact)

	inventory_panel = Panel.new()
	inventory_panel.position = Vector2(850, 58)
	inventory_panel.size = Vector2(400, 220)
	inventory_panel.visible = false
	_style_panel(inventory_panel, Color("#17131df0"))
	ui_root.add_child(inventory_panel)
	inventory_text = _label(inventory_panel, Vector2(18, 14), Vector2(360, 190), 17, Color("#eee3e3"))
	inventory_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	dialogue_panel = Panel.new()
	dialogue_panel.position = Vector2(250, 578)
	dialogue_panel.size = Vector2(1000, 128)
	dialogue_panel.visible = false
	_style_panel(dialogue_panel, Color("#100e16f2"))
	ui_root.add_child(dialogue_panel)

	dialogue_portrait = TextureRect.new()
	dialogue_portrait.position = Vector2(10, 8)
	dialogue_portrait.size = Vector2(92, 110)
	dialogue_portrait.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	dialogue_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dialogue_panel.add_child(dialogue_portrait)

	speaker_label = _label(dialogue_panel, Vector2(116, 10), Vector2(650, 24), 16, Color("#d9b48f"))
	dialogue_text = _label(dialogue_panel, Vector2(116, 38), Vector2(650, 78), 19, Color("#f0e9e9"))
	dialogue_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	continue_button = _button(dialogue_panel, "ДАЛЕЕ  ›", Vector2(790, 38), Vector2(190, 58))
	continue_button.pressed.connect(_advance_dialogue)

func _style_panel(panel: Panel, color: Color) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = Color("#826675")
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	panel.add_theme_stylebox_override("panel", style)

func _label(parent: Control, pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label

func _button(parent: Control, caption: String, pos: Vector2, size: Vector2) -> Button:
	var button := Button.new()
	button.text = caption
	button.position = pos
	button.size = size
	button.add_theme_font_size_override("font_size", 17)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#302433")
	normal.border_color = Color("#92727e")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(4)
	var hover := normal.duplicate()
	hover.bg_color = Color("#594051")
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_color_override("font_color", Color("#f2e9eb"))
	parent.add_child(button)
	return button

func _add_move_button(caption: String, pos: Vector2, size: Vector2, direction: Vector2) -> void:
	var button := _button(ui_root, caption, pos, size)
	button.button_down.connect(func(): move_vector = direction)
	button.button_up.connect(func(): if move_vector == direction: move_vector = Vector2.ZERO)
	button.mouse_exited.connect(func(): if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and move_vector == direction: move_vector = Vector2.ZERO)

func _show_menu() -> void:
	menu_open = true
	menu_layer = Control.new()
	menu_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	menu_layer.z_index = 100
	ui_root.add_child(menu_layer)

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.025, 0.018, 0.035, 0.84)
	menu_layer.add_child(shade)

	var title := _label(menu_layer, Vector2(0, 185), Vector2(1280, 90), 58, Color("#eee2e4"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.text = "MUSIC AT SUNSET"

	var sub := _label(menu_layer, Vector2(0, 282), Vector2(1280, 38), 18, Color("#c29ca8"))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.text = "ПСИХОЛОГИЧЕСКИЙ ХОРРОР • ЭПИЗОД 1"

	var start := _button(menu_layer, "НАЧАТЬ ИСТОРИЮ", Vector2(450, 400), Vector2(380, 72))
	start.add_theme_font_size_override("font_size", 23)
	start.pressed.connect(_start_game)

	var note := _label(menu_layer, Vector2(0, 500), Vector2(1280, 30), 14, Color("#b7a4aa"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.text = "ИССЛЕДУЙ • ОСМАТРИВАЙ • НАХОДИ СВЯЗИ"

func _start_game() -> void:
	menu_open = false
	menu_layer.queue_free()
	_enter_room("bedroom")
	_show_dialogue([
		{"speaker":"Саша","text":"Хмм..."},
		{"speaker":"Голос","text":"Сыграешь?"},
		{"speaker":"Саша","text":"Насколько я помню, меня мама звала..."}
	], "sasha")

func _enter_room(next_id: String) -> void:
	room_id = next_id
	var data: Dictionary = ROOMS[room_id]
	var texture := load(str(data["background"])) as Texture2D
	if texture:
		background.texture = texture
		var scale_factor := 720.0 / float(texture.get_height())
		background.scale = Vector2.ONE * scale_factor
		background.position = Vector2(640, 360)
	player.position = data["spawn"]
	player.texture = idle_front
	click_target = Vector2(-1, -1)
	room_label.text = "MUSIC AT SUNSET   /   " + str(data["title"])
	hint_label.text = "Коснись пола, чтобы идти • Подойди к предмету для осмотра"
	_update_inventory()

func _process(delta: float) -> void:
	if menu_open or dialogue_open or completed:
		return
	var direction := move_vector
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direction.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direction.y += 1.0

	if direction.length() > 0.1:
		direction = direction.normalized()
		click_target = Vector2(-1, -1)
	elif click_target.x >= 0:
		direction = (click_target - player.position).normalized()
		if player.position.distance_to(click_target) < 14:
			click_target = Vector2(-1, -1)
			direction = Vector2.ZERO

	if direction.length() > 0.1:
		player.position += direction * MOVE_SPEED * delta
		player.position.x = clampf(player.position.x, WALK_MIN.x, WALK_MAX.x)
		player.position.y = clampf(player.position.y, WALK_MIN.y, WALK_MAX.y)
		walk_clock += delta
		if absf(direction.x) > absf(direction.y):
			if walk_frames.size() > 0:
				player.texture = walk_frames[int(walk_clock / 0.12) % walk_frames.size()]
			player.flip_h = direction.x < 0
		else:
			player.texture = idle_back if direction.y < 0 else idle_front
		player.z_index = int(player.position.y / 10.0) + 10
	else:
		player.texture = idle_front if player.texture != idle_back else idle_back
	_update_nearby()

func _unhandled_input(event: InputEvent) -> void:
	if menu_open or dialogue_open:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		click_target = event.position
	elif event is InputEventScreenTouch and event.pressed:
		click_target = event.position

func _update_nearby() -> void:
	var objects: Array = ROOMS[room_id]["objects"]
	var nearest: Dictionary = {}
	var nearest_distance := INTERACT_RADIUS + 1.0
	for object in objects:
		var distance := player.position.distance_to(object["pos"])
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = object
	current_object = nearest if nearest_distance <= INTERACT_RADIUS else {}
	interact_button.visible = not current_object.is_empty() and not dialogue_open and not menu_open
	if not current_object.is_empty():
		interact_button.text = "ОСМОТРЕТЬ  •  " + str(current_object["name"])
		hint_label.text = "Рядом: " + str(current_object["name"])
	else:
		hint_label.text = "Коснись пола, чтобы идти • Подойди к предмету для осмотра"

func _interact() -> void:
	if current_object.is_empty():
		return
	var object: Dictionary = current_object
	if object["id"] == "band" and inventory.has("Палочка Вероники"):
		_show_dialogue([
			{"speaker":"Ника","text":"БОЖЕ! СПАСИБО ТЕБЕ ОГРОМНОЕ! Я НЕ ОСТАНУСЬ В ДОЛГУ!"},
			{"speaker":"Никита","text":"Ну хоть какое-то счастье."},
			{"speaker":"Саша","text":"Да, оки. Удачки."},
			{"speaker":"Саша","text":"Кажется, Эни всё же стоит набрать..."}
		], "kett")
		completed = true
		return
	if object.has("next_room"):
		_show_dialogue(object["lines"], str(object.get("portrait","sasha")), str(object["next_room"]))
		return
	_show_dialogue(object["lines"], str(object.get("portrait","sasha")), "", object)

func _show_dialogue(lines: Array, portrait_key: String = "sasha", next_room: String = "", object: Dictionary = {}) -> void:
	dialogue_lines = lines.duplicate(true)
	dialogue_index = 0
	current_object = object
	dialogue_open = true
	dialogue_panel.visible = true
	interact_button.visible = false
	if portraits.has(portrait_key) and portraits[portrait_key] != null:
		dialogue_portrait.texture = portraits[portrait_key]
	else:
		dialogue_portrait.texture = idle_front
	dialogue_panel.set_meta("next_room", next_room)
	_render_dialogue_line()

func _render_dialogue_line() -> void:
	if dialogue_lines.is_empty():
		return
	var line: Dictionary = dialogue_lines[dialogue_index]
	speaker_label.text = str(line.get("speaker","Саша"))
	dialogue_text.text = str(line.get("text",""))
	var speaker := str(line.get("speaker","Саша")).to_lower()
	var portrait_key := "sasha"
	if speaker.contains("кетт"):
		portrait_key = "kett"
	elif speaker.contains("вероник"):
		portrait_key = "veronika"
	elif speaker.contains("давид") or speaker.contains("ром"):
		portrait_key = "david"
	if portraits.has(portrait_key) and portraits[portrait_key] != null:
		dialogue_portrait.texture = portraits[portrait_key]
	continue_button.text = "ДАЛЕЕ  ›" if dialogue_index < dialogue_lines.size()-1 else "ЗАКРЫТЬ  ×"

func _advance_dialogue() -> void:
	if dialogue_index < dialogue_lines.size() - 1:
		dialogue_index += 1
		_render_dialogue_line()
		return
	var next_room := str(dialogue_panel.get_meta("next_room",""))
	var object := current_object
	dialogue_panel.visible = false
	dialogue_open = false
	if not object.is_empty() and object.has("item"):
		var item := str(object["item"])
		if not inventory.has(item):
			inventory.append(item)
			hint_label.text = "Получено: " + item
			_update_inventory()
	if next_room != "":
		_enter_room(next_room)
		return
	if not object.is_empty() and object["id"] == "wand":
		hint_label.text = "Найден предмет: Палочка Вероники. Отнеси её музыкантам."
	_update_nearby()

func _toggle_inventory() -> void:
	inventory_panel.visible = not inventory_panel.visible
	_update_inventory()

func _update_inventory() -> void:
	if inventory_text == null:
		return
	var text := "ИНВЕНТАРЬ\n\n"
	if inventory.is_empty():
		text += "Пока пусто"
	else:
		for item in inventory:
			text += "•  " + item + "\n"
	inventory_text.text = text
