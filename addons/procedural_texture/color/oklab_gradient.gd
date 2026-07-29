@tool
class_name OklabGradient
extends Resource

signal stop_count_changed

@export_tool_button("Refresh") var refresh_func:= _refresh

@export var colors: Array[OklchColor] = []
@export var stops:= PackedFloat32Array()

var size_cache:= 0


func get_colors() -> PackedFloat32Array:
	var colors_:= PackedFloat32Array()
	for color in colors:
		var oklab_pma:= color.get_oklab_pma()
		colors_.push_back(oklab_pma.r)
		colors_.push_back(oklab_pma.g)
		colors_.push_back(oklab_pma.b)
		colors_.push_back(oklab_pma.a)

	return colors_


func get_stops() -> PackedFloat32Array:
	var stops_:= PackedFloat32Array()
	for stop in stops:
		stops_.push_back(stop)

	return stops_


func _notification(what: int) -> void:
	if what == NOTIFICATION_RESOURCE_DESERIALIZED:
		_refresh()


func _refresh() -> void:
	if colors.size() == size_cache:
		emit_changed()
		return

	size_cache = colors.size()
	for color in colors:
		if color != null and not color.changed.is_connected(emit_changed):
			color.changed.connect(emit_changed)

	stop_count_changed.emit()
