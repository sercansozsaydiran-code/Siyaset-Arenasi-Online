
extends Control

func _ready():
    var background = ColorRect.new()
    background.color = Color("#101827")
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var layout = VBoxContainer.new()
    layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layout.add_theme_constant_override("separation", 12)
    add_child(layout)

    var title = Label.new()
    title.text = "TÜRKİYE - 81 ŞEHİR"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 28)
    title.add_theme_color_override("font_color", Color.WHITE)
    layout.add_child(title)

    var scroll = ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    layout.add_child(scroll)

    var list = VBoxContainer.new()
    list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.add_child(list)

    var file = FileAccess.open("res://data/cities.json", FileAccess.READ)

    if file == null:
        push_error("Şehir dosyası açılamadı")
        return

    var data = JSON.parse_string(file.get_as_text())

    if data == null or not data.has("cities"):
        push_error("Şehir verisi okunamadı")
        return

    for city in data["cities"]:
        var button = Button.new()
        button.text = str(city["id"]) + " - " + str(city["name"]) + " (" + str(city["region"]) + ")"
        button.custom_minimum_size.y = 55
        list.add_child(button)

        button.pressed.connect(select_city.bind(str(city["name"])))

func select_city(city_name):
    get_tree().root.set_meta("selected_city", city_name)
    get_tree().change_scene_to_file("res://scenes/world3d.tscn")
