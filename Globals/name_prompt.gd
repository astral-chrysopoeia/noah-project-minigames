extends Control

@onready var letter1: Label = $Letter1
@onready var letter2: Label = $Letter2
@onready var letter3: Label = $Letter3

var letter1_value: String
var letter2_value: String
var letter3_value: String

var active: bool
var slot: int
var letter

func _ready():
	active = false

func activate():
	active = true
	slot = 1
	letter1_value = "A"
	letter2_value = "A"
	letter3_value = "A"

func _input(event: InputEvent) -> void:
	if not active:
		return
	if event.is_action_pressed("navUp") or event.is_action_pressed("forward"):
		pass
	if event.is_action_pressed("navDown") or event.is_action_pressed("back"):
		pass
	if event.is_action_pressed("navLeft") or event.is_action_pressed("left"):
		slot -= 1
		if slot <= 0:
			slot = 3
	if event.is_action_pressed("navRight") or event.is_action_pressed("right"):
		slot += 1
		if slot >= 4:
			slot = 1

func move_selector():
	pass

func change_letter(slot, direction):
	match slot:
		1:
			pass
		2:
			pass
		3:
			pass
	pass
