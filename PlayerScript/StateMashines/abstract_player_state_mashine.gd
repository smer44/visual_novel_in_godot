extends CharacterBody3D
class_name AbstractPlayerStateMashine


var state : AbstractPlayerState

func change_state(new_state : AbstractPlayerState):
	if state:
		state.on_exit(self)
	state = new_state
	state.on_enter(self)

func _process(delta: float) -> void:
	if state:
		state.on_process(delta,self)
	move_and_slide()
