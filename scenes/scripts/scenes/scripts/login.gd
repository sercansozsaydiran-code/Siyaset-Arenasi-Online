
extends Control

var username_input: LineEdit
var email_input: LineEdit
var password_input: LineEdit

func _ready():
    var background = ColorRect.new()
    background.color = Color("#101827")
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)

    var layout = VBoxContainer.new()
    layout.anchor_left = 0.1
    layout.anchor_right = 0.9
    layout.anchor_top = 0.2
    layout.anchor_bottom = 0.8
    layout.add_theme_constant_override("separation", 18)
    add_child(layout)

    var title = Label.new()
    title.text = "OYUNCU HESABI"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 30)
    layout.add_child(title)

    username_input = LineEdit.new()
    username_input.placeholder_text = "Oyuncu adı"
    layout.add_child(username_input)

    email_input = LineEdit.new()
    email_input.placeholder_text = "E-posta adresi"
    layout.add_child(email_input)

    password_input = LineEdit.new()
    password_input.placeholder_text = "Şifre"
    password_input.secret = true
    layout.add_child(password_input)

    var register_button = Button.new()
    register_button.text = "HESAP OLUŞTUR"
    register_button.custom_minimum_size.y = 65
    layout.add_child(register_button)
    register_button.pressed.connect(register_account)

    var message = Label.new()
    message.name = "Message"
    message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(message)

func register_account():
    var message = get_node("Message")
    if username_input.text.strip_edges().is_empty():
        message.text = "Oyuncu adını gir"
    elif not email_input.text.contains("@"):
        message.text = "Geçerli e-posta gir"
    elif password_input.text.length() < 8:
        message.text = "Şifre en az 8 karakter olmalı"
    else:
        message.text = "Ekran hazır. Sunucu bağlantısı henüz kurulmadı."
