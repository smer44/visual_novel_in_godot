extends AbstractFabler
class_name TextFabler

@export var ui_text: Label
@export var ui_text_control: Control

@export var text_key : String = "text"

func on_enter(entry) -> void:
	if entry == null:
		return 
	var text : String = entry.get(text_key, "")
	
	if ui_text:
		ui_text.text = text
	if not text:
		if ui_text_control:
			ui_text_control.hide()
	else:
		if ui_text_control and not ui_text_control.visible:
			ui_text_control.show()
		
		
	
	
