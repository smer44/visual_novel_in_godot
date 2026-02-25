extends AbstractPlayerState
class_name Walk25DNoJumpState


@export var move_speed: float = 5.0      # m/s
var axisX = Vector3.RIGHT
var axisY = Vector3.BACK

func on_enter(_state_mashine : AbstractPlayerStateMashine) -> void:
	#disable animated sprite animation
	pass
	
func on_exit(_state_mashine : AbstractPlayerStateMashine) -> void:
	pass
	
func on_input(_event: InputEvent, _state_mashine : AbstractPlayerStateMashine) -> void:
	pass 

func on_process(_delta:float, state_mashine : AbstractPlayerStateMashine) -> void:
	var move_axis := Input.get_vector("Left", "Right", "Up", "Down")
	
	if move_axis.length() > 0.0001:
		var dir = project_2d_input(move_axis,axisX,axisY)
		state_mashine.velocity = dir * move_speed
	else:
		state_mashine.velocity = Vector3.ZERO
		state_mashine.change_state(state_mashine.idleState)
		


static func project_2d_input(input: Vector2 , ax : Vector3 ,ay : Vector3) -> Vector3:
	
	var dir := ax * input.x + ay * input.y
	return dir.normalized()
