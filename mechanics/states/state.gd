extends Node

# To pass nodes down the tree

func _get(property: StringName) -> Variant:
	var path: NodePath = NodePath(property)
	if has_node(path):
		return get_node(path)
	return null
