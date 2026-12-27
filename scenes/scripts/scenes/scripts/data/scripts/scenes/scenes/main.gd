
extends Control

func _ready():
    var bg = ColorRect.new()
    bg.color = Color("#101827")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)

    var title = Label.new()
    title.text = "SIYASET ARENASI ONLINE"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 32)
    title.add_theme_color_override("font_color", Color.WHITE)
    title.anchor_left = 0.05
    title.anchor_right = 0.95
    title.anchor_top = 0.16
    title.anchor_bottom = 0.25
    add_child(title)

    var slogan = Label.new()
    slogan.text = "Türkiye'nin geleceğini sen yönet"
    slogan.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    slogan.anchor_left = 0.05
    slogan.anchor_right = 0.95
    slogan.anchor_top = 0.26
    slogan.anchor_bottom = 0.32
    add_child(slogan)

    var menu = VBoxContainer.new()
    menu.anchor_left = 0.12
    menu.anchor_right = 0.88
    menu.anchor_top = 0.43
    menu.anchor_bottom = 0.78
    menu.add_theme_constant_override("separation", 18)
    add_child(menu)

    var start_button = Button.new()
    start_button.text = "OYUNA BAŞLA"
    start_button.custom_minimum_size = Vector2(0, 72)
    start_button.add_theme_font_size_override("font_size", 22)
    menu.add_child(start_button)
    start_button.pressed.connect(start_game)

    for item in ["HESAP OLUŞTUR", "GİRİŞ YAP", "AYARLAR"]:
        var button = Button.new()
        button.text = item
        button.custom_minimum_size = Vector2(0, 72)
        button.add_theme_font_size_override("font_size", 22)
        menu.add_child(button)
        button.pressed.connect(show_message.bind(item))

func start_game():
    get_tree().change_scene_to_file("res://scenes/cities.tscn")

func show_message(item):
    print(item, " sistemi henüz geliştirilmedi.")
