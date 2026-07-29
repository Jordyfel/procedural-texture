@tool
class_name OklchColor
extends Resource

var setting:= false

@export_custom(PROPERTY_HINT_NONE, "", PROPERTY_USAGE_EDITOR) var color: Color:
	get:
		var oklch:= Color(l, c, h, a)
		return Oklab.oklab_to_linear(Oklab.oklch_to_oklab(oklch)).linear_to_srgb()
	set(value):
		color = value
		var oklch:= Oklab.oklab_to_oklch(Oklab.linear_to_oklab(value.srgb_to_linear()))
		setting = true
		l = oklch.r
		c = oklch.g
		h = oklch.b
		a = oklch.a
		setting = false
		emit_changed()


@export_range(0.0, 1.0, 0.01) var l:= 1.0:
	set(value):
		l = value
		if not setting:
			emit_changed()

@export_range(0.0, 0.4, 0.01) var c:= 0.0:
	set(value):
		c = value
		if not setting:
			emit_changed()

@export_range(-180.0, 360.0, 0.1) var h:= 0.0:
	set(value):
		h = value
		if not setting:
			emit_changed()

@export_range(0.0, 1.0, 0.001) var a:= 1.0:
	set(value):
		a = value
		if not setting:
			emit_changed()


func get_oklab_pma() -> Color:
	var oklab:= Oklab.oklch_to_oklab(Color(l, c, h, a))
	return Color(oklab.r * oklab.a, oklab.g * oklab.a, oklab.b * oklab.a, oklab.a)
