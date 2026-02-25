extends AbstractFablerState
class_name ChoiceState

@export var ui_choice_vbox: VBoxContainer
@export var ui_choice_panel: Control

func _ready() -> void:
	if ui_choice_panel:
		ui_choice_panel.hide()

func on_enter(state_mashine : Fabler)-> void:
	if ui_choice_vbox == null:
		push_warning("WaitChoiceState: ui_choice_vbox is not assigned.")
		return
		
	if ui_choice_panel == null:
		push_warning("WaitChoiceState: ui_choice_panel is not assigned.")

	
	if ui_choice_panel and not ui_choice_panel.visible:
		ui_choice_panel.show()
		
	for child in ui_choice_vbox.get_children():
		child.queue_free()
		
	var current_entry: Dictionary = state_mashine.current_entry
	
	var choices = current_entry.get("choices", [])
	
	for choice_item in choices:
		var choice: Dictionary = choice_item
		var button  = _new_choice_button(state_mashine, choice)
		ui_choice_vbox.add_child(button)
		


func _new_choice_button(state_mashine : Fabler, choice: Dictionary ) ->Button:
	#print("ChoiceState._add_choice_button : choice %s" % choice)
	var button := Button.new()
	var choice_text := str(choice.get("text", ""))
	var goto_string := str(choice.get("goto", ""))
	button.text = choice_text
	
	if goto_string.is_empty():
		button.disabled = true
		push_warning("WaitChoiceState: choice has empty 'goto': %s" % choice)
	else:
		# Bind state_mashine and goto target to the pressed callback
		button.pressed.connect(_on_choice_pressed.bind(state_mashine, goto_string))
	return button
			
func _on_choice_pressed(state_mashine: Fabler, goto_string: String) -> void:
	# Optional: hide the menu immediately after selecting
	if ui_choice_panel != null:
		ui_choice_panel.hide()

	var entry: Dictionary = state_mashine._get_label_in_current_knowledge(goto_string)
	state_mashine.on_enter_entry(entry)
		
	
	
	
