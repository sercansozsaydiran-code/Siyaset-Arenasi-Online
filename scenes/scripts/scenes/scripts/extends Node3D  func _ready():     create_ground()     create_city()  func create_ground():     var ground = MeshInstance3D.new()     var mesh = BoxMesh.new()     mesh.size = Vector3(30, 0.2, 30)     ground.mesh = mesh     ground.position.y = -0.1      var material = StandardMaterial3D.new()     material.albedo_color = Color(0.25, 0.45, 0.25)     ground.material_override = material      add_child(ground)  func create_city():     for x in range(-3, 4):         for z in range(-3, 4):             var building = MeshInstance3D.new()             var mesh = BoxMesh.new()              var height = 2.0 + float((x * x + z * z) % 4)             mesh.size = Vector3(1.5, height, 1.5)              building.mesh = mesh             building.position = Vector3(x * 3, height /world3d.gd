extends Node3D

func _ready():
    create_ground()
    create_city()

func create_ground():
    var ground = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(30, 0.2, 30)
    ground.mesh = mesh
    ground.position.y = -0.1

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.25, 0.45, 0.25)
    ground.material_override = material

    add_child(ground)

func create_city():
    for x in range(-3, 4):
        for z in range(-3, 4):
            var building = MeshInstance3D.new()
            var mesh = BoxMesh.new()

            var height = 2.0 + float((x * x + z * z) % 4)
            mesh.size = Vector3(1.5, height, 1.5)

            building.mesh = mesh
            building.position = Vector3(x * 3, height / 2, z * 3)

            var material = StandardMaterial3D.new()
            material.albedo_color = Color(0.65, 0.68, 0.72)
            building.material_override = material

            add_child(building)
