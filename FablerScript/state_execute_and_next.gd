extends AbstractFablerState
class_name ExecuteAndNextState


#state in what events are executed without any waiting. 


func input_owner(_event: InputEvent, _state_mashine : Fabler) -> void:
	pass
	
func process_owner(_delta: float, state_mashine : Fabler) -> void:
	state_mashine.advance_to_next_entry()
