extends AbstractFablerState
class_name WaitClickState



func input_owner(event: InputEvent, state_mashine : Fabler) -> void:
	# Advance on left mouse click
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed and not mb.is_echo():
			state_mashine.advance_to_next_entry()
