@tool
class_name LightSource2D
extends PointLight2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not Engine.is_editor_hint():
		return
	child_entered_tree.connect(_on_children_changed)
	child_exiting_tree.connect(_on_children_changed)
	update_configuration_warnings()

func _on_children_changed(_child: Node):
	update_configuration_warnings()

func _get_configuration_warnings() -> PackedStringArray:
	var has_sprite: bool = false
	for child in get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			has_sprite = true
			break
	if not has_sprite:
		return PackedStringArray([
			"Add a Sprite2D or AnimatedSprite2D"
		])
	else:
		return PackedStringArray()
