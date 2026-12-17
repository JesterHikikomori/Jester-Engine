extends Node2D

const ART := "res://art/"
const WALK_SPEED := 230.0
const ROOM_NAMES := {"bedroom":"КОМНАТА САШИ","hall":"ЗАЛ","kitchen":"КУХНЯ","outside":"ВОКЗАЛ","train":"ЭЛЕКТРИЧКА","uni":"УНИВЕРСИТЕТ","cafe":"У МЫШКИ"}
const LINES := {
 "intro":["за что, черт возьми?","Я понимала, что это конец.","Но именно тогда...","Я услышала её...","дура...","Прошло 3 дня."],
 "bedroom":["хмм..."],
 "hall":["Когда мы всё посмотрели, можно идти на кухню через зал."],
 "kitchen":["На кухне стоит мама и занимается своим делом."],
 "outside":["После того, как мы выйдем, нас выкинет на территорию вокзала."],
 "train":["Я...","Не помню, что было со мной, когда я была маленькой...","Всё очень смутно. Как будто в тумане..","Я боялась неизвестности. И сейчас боюсь.","Андрей...","Где же он сейчас, черт возьми?","Так узнай.","Предлагаю расследование.","Можно в его университет заглянуть. Там будет больше теорий."],
 "uni":["Саша стоит возле уника, где учится знакомая Андрея. Около него надо найти Эни."],
 "cafe":["У Мышки."]
}
const OBJECT_LINES := {
 "Гитара":["хмм..."],
 "Плакаты":["зачем они тебе?","Ну... Наверное, чтобы не забыть что слушаю и смотрела.","Ты же аниме смотришь и вокалоидов слушаешь. Зачем тебе плакаты с метал группой и хоррор фильмами?","Ну… после Андрея осталось"],
 "Стол":["на нем бы убраться..."],
 "Компьютер":["нет смысла его включать, я скоро в университет пойду"],
 "Кровать":["надо бы её застелить... Хотя, я потом опять её сбью. Нет смысла."],
 "Фигурки":["фигурочность!!! (Фигурность)","имба аниме, кстати.","помнишь?","что именно?","это было не только твоё любимое аниме...","да, помню...","его же любил Андрей.","да. И?","не хочешь выкинуть её?","все у тебя нормально?!","задай этот вопрос себе.","....","Что с тобой говорить!"]
}
# Kett is a woman. Use feminine references in all future character dialogue.
const CHARACTER_GENDER := {"Кетт":"женщина"}
var room := "bedroom"
var line_list: Array[String] = []
var line_index := 0
var player_x := 500.0
var move_axis := 0.0
var walk_clock := 0.0
var title_screen := true
var inventory: Array[String] = []
var background: Sprite2D
var player: Sprite2D
var ui: CanvasLayer
var room_label: Label
var speaker_label: Label
var dialogue_label: Label
var inventory_label: Label
var next_button: Button
var hotspot_layer: Control
var dialogue_panel: ColorRect
var portrait: TextureRect
var title_overlay: ColorRect
var inventory_panel: Panel
var inventory_open := false

func _ready() -> void:
 _make_world()
 _make_ui()
 _set_room_background()
 _set_lines(LINES["intro"])
 _show_title()

func _make_world() -> void:
 background = Sprite2D.new()
 background.texture = load(ART + "bedroom.svg")
 background.position = Vector2(640, 360)
 add_child(background)
 var atlas: Texture2D = load(ART + "sasha_walk_atlas.webp")
 var frames: Array[Texture2D] = []
 for frame_index in range(3):
  var frame := AtlasTexture.new()
  frame.atlas = atlas
  frame.region = Rect2(frame_index * 80, 0, 80, 220)
  frames.append(frame)
 player = Sprite2D.new()
 player.texture = frames[0]
 player.position = Vector2(player_x, 390)
 player.scale = Vector2(1.38, 1.38)
 player.z_index = 5
 add_child(player)
 player.set_meta("frames", frames)

func _set_room_background() -> void:
 var backgrounds := {"bedroom":"bedroom.svg","hall":"hall.svg","kitchen":"kitchen.svg","outside":"outside.svg","train":"train.svg","uni":"uni.svg","cafe":"cafe.svg"}
 background.texture = load(ART + str(backgrounds.get(room, "bedroom.svg")))

func _make_ui() -> void:
 ui = CanvasLayer.new()
 add_child(ui)
 var top := ColorRect.new()
 top.position = Vector2(0,0)
 top.size = Vector2(1280,54)
 top.color = Color("#111019ee")
 ui.add_child(top)
 room_label = _label(Vector2(30,15),Vector2(760,28),16,Color("#d7c19a"))
 inventory_label = _label(Vector2(830,15),Vector2(420,28),14,Color("#c8b9b4"))
 inventory_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

 dialogue_panel = ColorRect.new()
 dialogue_panel.position = Vector2(0,552)
 dialogue_panel.size = Vector2(1280,168)
 dialogue_panel.color = Color("#100f18f5")
 ui.add_child(dialogue_panel)
 var top_rule := ColorRect.new()
 top_rule.position = Vector2(0,552)
 top_rule.size = Vector2(1280,2)
 top_rule.color = Color("#8d6674")
 ui.add_child(top_rule)

 portrait = TextureRect.new()
 portrait.texture = load(ART + "sasha_idle.svg")
 portrait.position = Vector2(28,572)
 portrait.size = Vector2(104,128)
 portrait.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
 portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
 ui.add_child(portrait)
 speaker_label = _label(Vector2(154,574),Vector2(760,24),15,Color("#d8b77c"))
 dialogue_label = _label(Vector2(154,608),Vector2(850,82),23,Color("#eee7e2"))
 dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 next_button = _button("ДАЛЕЕ  ›",Vector2(1055,624),Vector2(190,54),Color("#493642"))
 next_button.pressed.connect(_advance)

 hotspot_layer = Control.new()
 hotspot_layer.position = Vector2(0,54)
 hotspot_layer.size = Vector2(1280,498)
 hotspot_layer.mouse_filter = Control.MOUSE_FILTER_PASS
 ui.add_child(hotspot_layer)

 _add_move_button("‹",Vector2(28,456),-1)
 _add_move_button("›",Vector2(112,456),1)
 var bag_button := _button("СУМКА",Vector2(1090,66),Vector2(150,42),Color("#211d29cc"))
 bag_button.pressed.connect(_toggle_inventory)
 inventory_panel = Panel.new()
 inventory_panel.position = Vector2(820,116)
 inventory_panel.size = Vector2(420,180)
 inventory_panel.visible = false
 var style := StyleBoxFlat.new()
 style.bg_color = Color("#17141fee")
 style.border_color = Color("#8b6875")
 style.set_border_width_all(2)
 style.set_corner_radius_all(5)
 inventory_panel.add_theme_stylebox_override("panel",style)
 ui.add_child(inventory_panel)

 title_overlay = ColorRect.new()
 title_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 title_overlay.color = Color("#090811ee")
 ui.add_child(title_overlay)
 var title := _label(Vector2(0,190),Vector2(1280,90),54,Color("#e2d4d0"))
 title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 title.text = "MUSIC AT SUNSET"
 var subtitle := _label(Vector2(0,285),Vector2(1280,42),18,Color("#b28a91"))
 subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 subtitle.text = "ИСТОРИЯ, КОТОРУЮ НЕ ХОЧЕТСЯ ВСПОМИНАТЬ"
 var start := _button("НАЧАТЬ",Vector2(510,410),Vector2(260,64),Color("#674555"))
 start.add_theme_font_size_override("font_size",22)
 start.pressed.connect(_start_game)

func _label(pos:Vector2,size:Vector2,font_size:int,color:Color)->Label:
 var l := Label.new()
 l.position=pos
 l.size=size
 l.add_theme_font_size_override("font_size",font_size)
 l.add_theme_color_override("font_color",color)
 ui.add_child(l)
 return l

func _button(caption:String,pos:Vector2,size:Vector2,tint:Color)->Button:
 var b := Button.new()
 b.text=caption
 b.position=pos
 b.size=size
 b.add_theme_font_size_override("font_size",16)
 var normal := StyleBoxFlat.new()
 normal.bg_color=tint
 normal.border_color=Color("#9a7880")
 normal.set_border_width_all(1)
 normal.set_corner_radius_all(4)
 var hover := normal.duplicate()
 hover.bg_color=Color("#755064")
 b.add_theme_stylebox_override("normal",normal)
 b.add_theme_stylebox_override("hover",hover)
 b.add_theme_stylebox_override("pressed",hover)
 b.add_theme_color_override("font_color",Color("#eee4df"))
 return b

func _add_move_button(caption:String,pos:Vector2,axis:float)->void:
 var b:=_button(caption,pos,Vector2(72,58),Color("#19162099"))
 b.button_down.connect(func(): move_axis=axis)
 b.button_up.connect(func(): move_axis=0.0)
 ui.add_child(b)

func _process(delta:float)->void:
 if title_screen: return
 var axis:=move_axis
 if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): axis-=1.0
 if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): axis+=1.0
 axis=clampf(axis,-1.0,1.0)
 if axis!=0.0:
  player_x=clampf(player_x+axis*WALK_SPEED*delta,70.0,1210.0)
  walk_clock+=delta
  var frames:Array=player.get_meta("frames")
  player.texture=frames[1+(int(walk_clock/0.14)%2)]
  player.position.y=390.0+sin(walk_clock*18.0)*2.0
  player.flip_h=axis<0.0
 else:
  walk_clock=0.0
  player.position.y=390.0
  player.texture=player.get_meta("frames")[0]
 player.position.x=player_x

func _set_lines(lines:Array)->void:
 line_list.clear()
 for entry in lines: line_list.append(str(entry))
 line_index=0
 _refresh()

func _refresh()->void:
 room_label.text="MUSIC AT SUNSET   /   "+str(ROOM_NAMES.get(room,"ПРОЛОГ"))
 speaker_label.text="САША"
 dialogue_label.text=line_list[line_index] if line_list.size()>0 else ""
 inventory_label.text="СУМКА: "+(", ".join(inventory) if inventory.size()>0 else "пусто")
 _refresh_inventory()

func _refresh_inventory()->void:
 if inventory_panel==null: return
 for child in inventory_panel.get_children(): child.queue_free()
 var heading:=Label.new()
 heading.text="ИНВЕНТАРЬ"
 heading.position=Vector2(16,10)
 heading.add_theme_color_override("font_color",Color("#d9bd91"))
 inventory_panel.add_child(heading)
 var names:=inventory if inventory.size()>0 else ["Пока пусто"]
 for i in range(names.size()):
  var item:=Label.new()
  item.text="◇  "+names[i]
  item.position=Vector2(18,44+i*28)
  item.add_theme_color_override("font_color",Color("#e6d9d4"))
  inventory_panel.add_child(item)

func _toggle_inventory()->void:
 inventory_open=not inventory_open
 inventory_panel.visible=inventory_open

func _show_title()->void:
 title_overlay.visible=true
 for child in ui.get_children():
  if child!=title_overlay and child!=title_overlay.get_child(0): pass

func _start_game()->void:
 title_screen=false
 title_overlay.visible=false
 room="bedroom"
 _set_room_background()
 _set_lines(LINES["intro"])
 _make_hotspots()
 _refresh()

func _advance()->void:
 if title_screen: return
 if line_index<line_list.size()-1:
  line_index+=1
  _refresh()
  return
 match room:
  "bedroom": room="hall"
  "hall": room="kitchen"
  "kitchen":
   if not inventory.has("Бутерброды"):
    inventory.append("Бутерброды")
    _set_lines(["Еда на столе. Можно взять бутерброды с собой."])
    speaker_label.text="МАМА"
    _refresh()
    return
   room="outside"
  "outside": room="train"
  "train": room="uni"
  "uni": room="cafe"
  "cafe":
   _set_lines(["Конец текущего игрового фрагмента."])
   _refresh()
   return
 _set_room_background()
 _set_lines(LINES.get(room,["..."]))
 _make_hotspots()
 _refresh()

func _make_hotspots()->void:
 for child in hotspot_layer.get_children(): child.queue_free()
 if room!="bedroom": return
 var entries=[["Плакаты",Vector2(78,100)],["Кровать",Vector2(260,340)],["Компьютер",Vector2(650,225)],["Гитара",Vector2(890,320)],["Фигурки",Vector2(1010,350)],["Стол",Vector2(690,360)]]
 for entry in entries:
  var b:=_button(entry[0],entry[1],Vector2(130,34),Color("#17131cbb"))
  b.add_theme_font_size_override("font_size",13)
  b.pressed.connect(_inspect.bind(entry[0]))
  hotspot_layer.add_child(b)

func _inspect(object_name:String)->void:
 _set_lines(OBJECT_LINES.get(object_name,["..."]))
 speaker_label.text="САША"
 _refresh()
