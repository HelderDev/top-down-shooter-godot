extends Node
class_name DebugHelper

static func print_scene_tree(node: Node, indent: int = 0):
	var prefix = "  ".repeat(indent)
	print(prefix + node.name + " (" + node.get_class() + ")")
	
	for child in node.get_children():
		print_scene_tree(child, indent + 1)

static func find_node_by_name(root: Node, name: String) -> Node:
	if root.name == name:
		return root
	
	for child in root.get_children():
		var result = find_node_by_name(child, name)
		if result:
			return result
	
	return null
