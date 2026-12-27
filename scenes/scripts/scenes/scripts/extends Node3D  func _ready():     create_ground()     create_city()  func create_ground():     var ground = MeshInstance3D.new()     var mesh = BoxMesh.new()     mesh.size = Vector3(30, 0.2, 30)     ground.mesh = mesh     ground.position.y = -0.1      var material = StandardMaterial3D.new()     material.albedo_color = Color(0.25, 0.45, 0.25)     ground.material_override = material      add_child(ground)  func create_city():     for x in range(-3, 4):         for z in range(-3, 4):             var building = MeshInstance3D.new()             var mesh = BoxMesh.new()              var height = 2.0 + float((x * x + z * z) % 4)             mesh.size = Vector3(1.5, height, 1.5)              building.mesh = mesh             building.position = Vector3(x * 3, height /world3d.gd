extends Node3D

func _ready():
    create_ground()
    create_roads()
    create_city()

func create_ground():
    var ground = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(40, 0.2, 40)
    ground.mesh = mesh
    ground.position.y = -0.2

    var material = StandardMaterial3D.new()
    material.albedo_color = Color("#477447")
    ground.material_override = material
    add_child(ground)

func create_roads():
    for i in range(-2, 3):
        create_box(
            Vector3(40, 0.08, 2.5),
            Vector3(0, -0.04, i * 8),
            Color("#30343b")
        )
        create_box(
            Vector3(2.5, 0.08, 40),
            Vector3(i * 8, -0.03, 0),
            Color("#30343b")
        )

func create_city():
    for x in range(-4, 5):
        for z in range(-4, 5):
            if x % 2 == 0 and z % 2 == 0:
                continue

            var height = 3.0 + float(abs(x * 3 + z * 5) % 7)

            create_box(
                Vector3(2.2, height, 2.2),
                Vector3(x * 4, height / 2, z * 4),
                Color("#8795a5")
            )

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
