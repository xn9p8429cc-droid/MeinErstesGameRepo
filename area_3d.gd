extends Area3D
@onready var mesh := $MeshInstance3D
var material: StandardMaterial3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	material = mesh.get_active_material(0).duplicate()
	mesh.set_surface_override_material(0, material)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body: Node) -> void:
	if body is CharacterBody3D:
		material.albedo_color = Color.GREEN
		
func _on_body_exited(body: Node) -> void:
	if body is CharacterBody3D:
		material.albedo_color = Color.WHITE
