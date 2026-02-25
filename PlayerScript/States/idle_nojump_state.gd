extends AbstractPlayerState
class_name IdleNoJumpState

signal interaction_started(dialogue_position: DialoguePosition)
@export var interactArea : Area3D

func on_enter(_state_mashine : AbstractPlayerStateMashine) -> void:
	#disable animated sprite animation
	pass
	
func on_exit(_state_mashine : AbstractPlayerStateMashine) -> void:
	pass
	
func on_input(_event: InputEvent, _state_mashine : AbstractPlayerStateMashine) -> void:
	pass

func on_process(_delta:float, state_mashine : AbstractPlayerStateMashine) -> void:
	if Input.is_action_just_pressed("AnyMove"):
		state_mashine.change_state(state_mashine.walkState)
		
	if Input.is_action_just_pressed("Interact"):
		_try_start_interaction(state_mashine)



func _try_start_interaction(state_mashine: AbstractPlayerStateMashine) -> void:
	for body in interactArea.get_overlapping_bodies():
		if body is Interactable:
			var interactable:Variant = body
			var pos: DialoguePosition = interactable.dialogue_position
			interaction_started.emit(pos)
			state_mashine.change_state(state_mashine.interactingState)
		
		
		
	
