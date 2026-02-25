extends AbstractFabler
class_name ImageFabler

@export var ui_image: TextureRect
@export var ui_image_control: Control

@export var speaker_key: String = "speaker"
@export var exclude_keyword: String = "io"

@export_dir var portraits_folder: String = "res://Portraits"
@export var portrait_extension: String = ".png"

var old_speaker: String = ""

func file_path(file_name: String):
	return portraits_folder.path_join(file_name + portrait_extension)
	
func on_enter(entry) -> void:
	if entry == null:
		return
		
	var image_name = entry.get(speaker_key, "")

	if entry.is_empty() or not image_name or image_name == exclude_keyword:
		if ui_image_control.visible:
			ui_image_control.hide()
	
	elif old_speaker != image_name:
		if ui_image:
			var tex := load(file_path(image_name)) as Texture2D
			ui_image.texture = tex
		if not ui_image_control.visible:
			ui_image_control.show()

	old_speaker = image_name
