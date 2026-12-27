@tool
class_name EquilateralTriangleShape
extends TextureNodeShape

@export_range(0.001, 512, 0.01, "or_greater") var radius:= 20.0:
	set(value):
		radius = maxf(value, 0.001)
		material_parameters_changed.emit([&"shape_rect", &"shape_smoothing", &"shape_rounding"])


func _get_shape() -> Shape:
	return Shape.EQUILATERAL_TRIANGLE


func _get_name() -> String:
	return "Equilateral Triangle"


func _get_side_length() -> int:
	return ceili(radius * 2)
