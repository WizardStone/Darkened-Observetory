class_name TorchConfig
extends Resource

@export var intensity: int = 100
@export_color_no_alpha var colour: Color
@export_range(0.0, 360.0, 0.1, "or_less", "or_greater", "degrees") var angle: float = 30
@export var texture: Texture2D
