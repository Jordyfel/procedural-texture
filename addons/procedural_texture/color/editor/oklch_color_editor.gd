@tool
class_name OklchColorEditor
extends VBoxContainer

var color: OklchColor

@onready var texture_rect: TextureRect = %TextureRect


func _ready() -> void:
	_on_color_changed()


func set_color(new_color: OklchColor) -> void:
	if color == new_color:
		return
	if color != null and color.changed.is_connected(_on_color_changed):
		color.changed.disconnect(_on_color_changed)
	color = new_color
	if color != null:
		color.changed.connect(_on_color_changed)
		_on_color_changed()


func _on_color_changed() -> void:
	if not is_node_ready() or color == null:
		return

	var texture_rect_material:= texture_rect.material as ShaderMaterial
	var oklab_pma:= color.get_oklab_pma()
	texture_rect_material.set_shader_parameter(&"oklch_color", oklab_pma)
