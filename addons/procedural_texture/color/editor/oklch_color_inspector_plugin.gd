@tool
class_name OklchColorInspectorPlugin
extends EditorInspectorPlugin


func _can_handle(_object: Object) -> bool:
	return true


func _parse_property(
	object: Object,
	_type: Variant.Type,
	name: String,
	_hint_type: PropertyHint,
	_hint_string: String,
	_usage_flags: int,
	_wide: bool
) -> bool:
	var oklch_color:= object as OklchColor
	#if oklch_color != null:
		#add_property_editor(name, OklchColorEditor.new())
		#return true

	return false
