extends Area2D

@onready var XSprite = $X
@onready var OSprite = $O

signal clicked(this_cell)

var fill_state = Globals.FillState.FILL_NONE

func _ready():
	%X.visible = false
	%O.visible = false

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("click"):
		clicked.emit(self)

func fill(new_fill_state: Globals.FillState):
	if fill_state == Globals.FillState.FILL_NONE:
		fill_state = new_fill_state
		if fill_state == Globals.FillState.FILL_X:
			%X.visible = true
		elif fill_state == Globals.FillState.FILL_O:
			%O.visible = true

func change_color(new_color: Color):
	XSprite.modulate = new_color
	OSprite.modulate = new_color

func highlight(enable: bool):
	if enable == true:
		change_color(Color.LIGHT_GREEN)
	else:
		change_color(Color.BLACK)

func reset():
	fill_state = Globals.FillState.FILL_NONE
	%X.visible = false
	%O.visible = false
	highlight(false)
