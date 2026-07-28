@tool
class_name OklabStop
extends Resource

@export var color: Color:
	set(value):
		color = value
		set_oklch()
		emit_changed()


@export_range(0.0, 1.0, 0.01) var l:= 1.0:
	set(value):
		l = value
		set_color()
		emit_changed()

@export_range(0.0, 0.4, 0.01) var c:= 0.0:
	set(value):
		c = value
		set_color()
		emit_changed()

@export_range(0.0, 360.0, 0.1) var h:= 0.0:
	set(value):
		h = value
		set_color()
		emit_changed()

@export_range(0.0, 1.0, 0.001) var a:= 1.0:
	set(value):
		a = value
		set_color()
		emit_changed()


@export_range(0.0, 1.0, 0.001) var stop:= 0.0:
	set(value):
		stop = value
		emit_changed()


func set_oklch() -> void:
	var oklch:= Oklab.oklab_to_oklch(Oklab.linear_to_oklab(color.srgb_to_linear()))

	if not is_equal_approx(l, oklch.r):
		l = oklch.r
	if not is_equal_approx(c, oklch.g):
		c = oklch.g
	if not is_equal_approx(h, oklch.b):
		h = oklch.b
	if not is_equal_approx(a, oklch.a):
		a = oklch.a


func set_color() -> void:
	var oklch:= Color(l, c, h, a)
	var new_color = Oklab.oklab_to_linear(Oklab.oklch_to_oklab(oklch)).linear_to_srgb()
	if not color.is_equal_approx(new_color):
		color = new_color
