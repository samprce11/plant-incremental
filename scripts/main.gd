class_name Main
extends Control

@onready var money_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/LeftHBoxContainer/MoneyContainer/MoneyLabel
@onready var buy_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/RightHBoxContainer/BuyContainer/BuyButton
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var grid_container: GridContainer = $MarginContainer/VBoxContainer/ScrollContainer/GridContainer
@onready var plant_base: Plant = $MarginContainer/VBoxContainer/ScrollContainer/GridContainer/Plant

const plant_scene: PackedScene = preload("uid://df8crb675wvjj")

var current_money: float = 0.00;
var displayed_money: float = 0.00;

var money_tween: Tween

func _ready() -> void:
	canvas_layer.visible = true
	
	money_label.text = "$ %.2f" % displayed_money
	
	buy_button.pressed.connect(_on_buy_button_pressed)
	plant_base.plant_harvested.connect(_on_plant_harvested)

func _on_buy_button_pressed() -> void:
		var new_plant = plant_scene.instantiate()
		new_plant.connect("plant_harvested", _on_plant_harvested)
		grid_container.add_child(new_plant)

func _on_plant_harvested() -> void:
	var old_money = displayed_money
	current_money += 15.00
	
	if money_tween and money_tween.is_valid():
		money_tween.kill()
		
	money_tween = create_tween().set_parallel(true)
	money_tween.tween_method(_update_money_text, old_money, current_money, 0.75 )\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		
	money_label.scale = Vector2(1.3, 1.3)
	money_tween.tween_property(money_label, "scale", Vector2.ONE, 0.5)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _update_money_text(value: float) -> void:
	displayed_money = value
	money_label.text = "$ %.2f" % displayed_money
	
