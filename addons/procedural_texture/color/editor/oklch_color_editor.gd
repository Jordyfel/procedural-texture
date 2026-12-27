@tool
class_name OklchColorEditor
extends EditorProperty

@export var test_color:= OklchColor.new():
	set(value):
		if test_color == value:
			return
		if test_color != null:
			test_color.changed.disconnect(_on_test_color_changed)
		test_color = value
		if test_color != null:
			test_color.changed.connect(_on_test_color_changed)

var color: OklchColor

@onready var texture_rect: TextureRect = %TextureRect


func _init() -> void:
	test_color.changed.connect(_on_test_color_changed)


func _on_test_color_changed() -> void:
	var texture_rect_material:= texture_rect.material as ShaderMaterial
	var oklab_pma:= test_color.get_oklab_pma()
	texture_rect_material.set_shader_parameter(&"oklch_color", oklab_pma)


func _update_property() -> void:
	color = get_edited_object().get(get_edited_property())
	var texture_rect_material:= texture_rect.material as ShaderMaterial
	var oklab_pma:= color.get_oklab_pma()
	texture_rect_material.set_shader_parameter(&"color", oklab_pma)
