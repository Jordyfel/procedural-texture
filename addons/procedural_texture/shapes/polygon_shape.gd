@tool
class_name PolygonShape
extends TextureNodeShape

@export_tool_button("Refresh") var refresh_func:= _refresh

@export var points:= PackedVector2Array()

var size_cache:= 0


func _refresh() -> void:
	var params: Array[StringName] = [
		&"shape_rect",
		&"shape_data",
		&"shape_smoothing",
		&"shape_rounding",
	]

	if points.size() != size_cache:
		params.push_back(&"shape_data_start")
		params.push_back(&"shape_data_count")

	size_cache = points.size()

	material_parameters_changed.emit(params)


func _set_parameter(
	param_name: StringName,
	param: PackedByteArray,
	instance_index: int,
	second_instance: bool,
	texture_size: Vector2,
	slice_accums: Dictionary[StringName, int]
) -> void:
	super(param_name, param, instance_index, second_instance, texture_size, slice_accums)
	match param_name:
		&"shape_data":
			if second_instance:
				return

			var data_start: int = slice_accums.get_or_add(&"shape_data_count", 0)

			var pos:= Vector2()
			var end:= Vector2()
			for point in points:
				pos = pos.min(point)
				end = end.max(point)

			var side_length:= maxf(end.x, end.y)
			var offset:= (end - pos) / 2
			for i in range(points.size()):
				var x_offset:= (data_start + i * 2) * 4
				var y_offset:= (data_start + i * 2 + 1) * 4
				param.encode_float(x_offset, (points[i].x - offset.x) / side_length)
				param.encode_float(y_offset, (points[i].y - offset.y) / side_length)

			slice_accums[&"shape_data_count"] = data_start + _get_shape_data_float_count()


func _get_shape() -> Shape:
	return Shape.POLYGON


func _get_name() -> String:
	return "Polygon"


func _get_side_length() -> int:
	var end:= Vector2()
	for point in points:
		end = end.max(point)

	return ceili(maxf(end.x, end.y))


func _get_shape_data_float_count() -> int:
	return points.size() * 2
