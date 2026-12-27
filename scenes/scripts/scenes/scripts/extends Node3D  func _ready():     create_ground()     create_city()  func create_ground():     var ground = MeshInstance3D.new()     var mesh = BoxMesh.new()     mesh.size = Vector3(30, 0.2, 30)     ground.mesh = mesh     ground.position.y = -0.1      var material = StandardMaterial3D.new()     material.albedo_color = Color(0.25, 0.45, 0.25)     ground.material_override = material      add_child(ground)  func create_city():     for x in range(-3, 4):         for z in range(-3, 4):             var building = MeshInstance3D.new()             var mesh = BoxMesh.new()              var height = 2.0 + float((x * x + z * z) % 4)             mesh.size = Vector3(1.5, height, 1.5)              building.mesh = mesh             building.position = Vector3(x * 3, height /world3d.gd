extends Node3D

var player_position = Vector3(0, 0, 0)
var move_speed = 8.0
var camera

func _ready():
    camera = get_node("Camera3D")
    create_ground()
    create_roads()
    create_city()
    create_controls()

func _process(delta):
    var direction = Vector3.ZERO

    if Input.is_action_pressed("ui_up"):
        direction.z -= 1
    if Input.is_action_pressed("ui_down"):
        direction.z += 1
    if Input.is_action_pressed("ui_left"):
        direction.x -= 1
    if Input.is_action_pressed("ui_right"):
        direction.x += 1

    if direction != Vector3.ZERO:
        player_position += direction.normalized() * move_speed * delta
        camera.position.x = player_position.x
        camera.position.z = player_position.z + 32

func create_ground():
    create_box(Vector3(40, 0.2, 40), Vector3(0, -0.2, 0), Color("#477447"))

func create_roads():
    for i in range(-2, 3):
        create_box(Vector3(40, 0.08, 2.5), Vector3(0, -0.04, i * 8), Color("#30343b"))
        create_box(Vector3(2.5, 0.08, 40), Vector3(i * 8, -0.03, 0), Color("#30343b"))

func create_city():
    for x in range(-4, 5):
        for z in range(-4, 5):
            if x % 2 == 0 and z % 2 == 0:
                continue
            var height = 3.0 + float(abs(x * 3 + z * 5) % 7)
            create_box(Vector3(2.2, height, 2.2), Vector3(x * 4, height / 2, z * 4), Color("#8795a5"))

func create_box(box_size, box_position, box_color):
    var building = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = box_size
    building.mesh = mesh
    building.position = box_position

    var material = StandardMaterial3D.new()
    material.albedo_color = box_color
    building.material_override = material
    add_child(building)

func create_controls():
    var ui = CanvasLayer.new()
    add_child(ui)

    var panel = Panel.new()
    panel.position = Vector2(20, 250)
    panel.size = Vector2(180, 180)
    ui.add_child(panel)

    var up = create_button(ui, "↑", Vector2(80, 255))
    var down = create_button(ui, "↓", Vector2(80, 375))
    var left = create_button(ui, "←", Vector2(20, 315))
    var right = create_button(ui, "→", Vector2(140, 315))

    up.button_down.connect(func(): Input.action_press("ui_up"))
    up.button_up.connect(func(): Input.action_release("ui_up"))
    down.button_down.connect(func(): Input.action_press("ui_down"))
    down.button_up.connect(func(): Input.action_release("ui_down"))
    left.button_down.connect(func(): Input.action_press("ui_left"))
    left.button_up.connect(func(): Input.action_release("ui_left"))
    right.button_down.connect(func(): Input.action_press("ui_right"))
    right.button_up.connect(func(): Input.action_release("ui_right"))

func create_button(parent, label, pos):
    var button = Button.new()
    button.text = label
    button.position = pos
    button.size = Vector2(55, 55)
    parent.add_child(button)
    return button
