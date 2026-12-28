@tool
class_name OklchColorInspectorPlugin
extends EditorInspectorPlugin


func _can_handle(object: Object) -> bool:
	return object is OklchColor


func _parse_begin(object: Object) -> void:
	var editor:= load("uid://nhmiq68eakxh").instantiate() as OklchColorEditor
	editor.set_color(object as OklchColor)
	add_custom_control(editor)
