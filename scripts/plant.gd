class_name Plant 
extends VBoxContainer

signal plant_harvested

@onready var button: Button = $Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const money_popup_scene: PackedScene = preload("uid://dx4iokwndd6pc")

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
		plant_harvested.emit()
		var money_popup = money_popup_scene.instantiate()
		add_child(money_popup)
		money_popup.popup(15.00, Vector2(global_position.x, global_position.y - 64))
