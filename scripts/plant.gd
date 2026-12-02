class_name Plant 
extends VBoxContainer

signal plant_harvested

@onready var button: Button = $Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var state: String = "not grown"

func _ready() -> void:
	button.pressed.connect(_on_button_pressed)

func _on_button_pressed():
	if state == "not grown":
		animation_player.play("grow")
		button.disabled = true
		button.text = "..."
		await animation_player.animation_finished
		button.text = "Harvest"
		button.disabled = false
		state = "grown"
		
	elif state == "grown":
		animation_player.play("RESET")
		animation_player.seek(0.0, false)
		button.text = "Plant"
		state = "not grown"
		Global.money += 1.0
		plant_harvested.emit()
