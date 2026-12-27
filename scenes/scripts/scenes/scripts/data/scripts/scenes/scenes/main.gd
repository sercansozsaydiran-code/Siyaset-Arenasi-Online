
extends Control

func _ready():
    var background = ColorRect.new()
    background.color = Color("#101827")
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var layout = VBoxContainer.new()
    layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layout.add_theme_constant_override("separation", 14)
    add_child(layout)

    var title = Label.new()
    title.text = "SIYASET ARENASI ONLINE"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 28)
    title.add_theme_color_override("font_color", Color("#e8c56a"))
    layout.add_child(title)

    var slogan = Label.new()
    slogan.text = "TÜRKİYE'NİN GELECEĞİNİ SEN YÖNET"
    slogan.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(slogan)

    var scroll = ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    layout.add_child(scroll)

    var menu = VBoxContainer.new()
    menu.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    menu.add_theme_constant_override("separation", 12)
    scroll.add_child(menu)

    add_menu_button(menu, "SİYASİ KARİYER", "career")
    add_menu_button(menu, "PARTİ KUR", "party")
    add_menu_button(menu, "PARTİLERE KATIL", "join")
    add_menu_button(menu, "TÜRKİYE HARİTASI", "map")
    add_menu_button(menu, "TBMM", "parliament")
    add_menu_button(menu, "CUMHURBAŞKANLIĞI", "presidency")
    add_menu_button(menu, "SEÇİMLER", "elections")
    add_menu_button(menu, "EKONOMİ", "economy")
    add_menu_button(menu, "ONLINE OYUNCULAR", "online")

func add_menu_button(parent, button_text, section):
    var button = Button.new()
    button.text = button_text
    button.custom_minimum_size = Vector2(0, 65)
    button.add_theme_font_size_override("font_size", 20)
    parent.add_child(button)
    button.pressed.connect(show_section.bind(section))

func show_section(section):
    if section == "career":
        get_tree().change_scene_to_file("res://scenes/career.tscn")
    else:
        print("Bu bölüm henüz geliştirilmedi: " + section)
