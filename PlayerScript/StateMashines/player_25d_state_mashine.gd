extends AbstractPlayerStateMashine
class_name Player25DStateMashine

@export var idleState : AbstractPlayerState

@export var walkState : AbstractPlayerState

@export var interactingState : AbstractPlayerState


func _ready():
	change_state(interactingState)


func _on_fabler_dialogue_stopped() -> void:
	change_state(idleState)
