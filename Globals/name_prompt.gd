extends Control

@onready var letter1: Label = $Letter1
@onready var letter2: Label = $Letter2
@onready var letter3: Label = $Letter3
@onready var selector: ColorRect = $Selector

const ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"

var letter1_value: String
var letter1_index: int
var letter2_value: String
var letter2_index: int
var letter3_value: String
var letter3_index: int
var active: bool
var slot: int
var username: String

func _ready():
	active = false

func activate():
	active = true
	slot = 1
	letter1_value = "A"
	letter1_index = 0
	letter2_value = "A"
	letter2_index = 0
	letter3_value = "A"
	letter3_index = 0

func _input(event: InputEvent) -> void:
	if not active:
		return
	if event.is_action_pressed("navUp") or event.is_action_pressed("forward"):
		change_letter("up")
	if event.is_action_pressed("navDown") or event.is_action_pressed("back"):
		change_letter("down")
	if event.is_action_pressed("navLeft") or event.is_action_pressed("left"):
		slot -= 1
		if slot <= 0:
			slot = 3
	if event.is_action_pressed("navRight") or event.is_action_pressed("right"):
		slot += 1
		if slot >= 4:
			slot = 1
	if event.is_action_pressed("interact"):
		username = letter1_value + letter2_value + letter3_value

func move_selector():
	match slot:
		1:
			position.x = 205
		2:
			position.x = 279
		3:
			position.x = 353

func change_letter(direction):
	match direction:
		"up":
			match slot:
				1:
					letter1_index = (letter1_index + 1) % 26
					letter1_value = ALPHABET[letter1_index]
					letter1.text = letter1_value
				2:
					letter2_index = (letter2_index + 1) % 26
					letter2_value = ALPHABET[letter2_index]
					letter2.text = letter2_value
				3:
					letter3_index = (letter3_index + 1) % 26
					letter3_value = ALPHABET[letter3_index]
					letter3.text = letter3_value
		"down":
			match slot:
				1:
					letter1_index = (letter1_index + 25) % 26
					letter1_value = ALPHABET[letter1_index]
					letter1.text = letter1_value
				2:
					letter2_index = (letter2_index + 25) % 26
					letter2_value = ALPHABET[letter2_index]
					letter2.text = letter2_value
				3:
					letter3_index = (letter3_index + 25) % 26
					letter3_value = ALPHABET[letter3_index]
					letter3.text = letter3_value
