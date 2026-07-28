@tool
class_name OklabGradient
extends Resource

signal stop_count_changed

@export_tool_button("Refresh") var refresh_func:= _refresh

@export var stops: Array[OklabStop] = []

var size_cache:= 0


func get_colors() -> PackedFloat32Array:
	var colors:= PackedFloat32Array()
	for stop in stops:
		var oklab:= Oklab.oklch_to_oklab(Color(stop.l, stop.c, stop.h, stop.a))
		colors.push_back(oklab.r * oklab.a)
		colors.push_back(oklab.g * oklab.a)
		colors.push_back(oklab.b * oklab.a)
		colors.push_back(oklab.a)

	return colors


func get_stops() -> PackedFloat32Array:
	var stops_:= PackedFloat32Array()
	for stop in stops:
		stops_.push_back(stop.stop)

	return stops_


func _notification(what: int) -> void:
	if what == NOTIFICATION_RESOURCE_DESERIALIZED:
		_refresh()


func _refresh() -> void:
	if stops.size() == size_cache:
		return

	size_cache = stops.size()
	for stop in stops:
		if stop != null and not stop.changed.is_connected(emit_changed):
			stop.changed.connect(emit_changed)

	stop_count_changed.emit()
