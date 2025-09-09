extends Camera3D

var target: CharacterBody3D
var min_y_rot := 70.0
var max_y_rot := 110.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player = get_tree().get_nodes_in_group("player")
	if player:
		target = player[0]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if target:
		look_at(target.global_position, Vector3.UP)
	#clamp horizontal rotation so the camera keeps the field in view
	rotation.y = clamp(rotation.y, deg_to_rad(min_y_rot), deg_to_rad(max_y_rot))
