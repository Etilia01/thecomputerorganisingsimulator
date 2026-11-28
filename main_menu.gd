extends MarginContainer
const levelscreen = preload("res://levelselect.tscn")
@onready var selector_one =$CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/CenterContainer/HBoxContainer/Selector
@onready var selector_two = $CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/CenterContainer2/HBoxContainer/Selector
@onready var selector_three =$CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/CenterContainer3/HBoxContainer/Selector
var selected = 0

func _ready():
	select(0)
func _process(delta):
	if Input.is_action_just_pressed("ui_down") and selected<=1:
		selected += 1
		select(selected)
	if Input.is_action_just_pressed("ui_up") and selected>=1:
		selected -= 1
		select(selected)
	elif Input.is_action_just_pressed("ui_accept"):
		selection_clicked(selected)
func select(_selected):
	selector_one.text =""
	selector_two.text =""
	selector_three.text =""
	if _selected == 0:
		selector_one.text =">"
	elif _selected == 1:
		selector_two.text =">"
	elif _selected == 2:
		selector_three.text =">"
		
func selection_clicked(_selected):
	if _selected== 0:
		get_parent().add_child(levelscreen.instantiate())
		queue_free()
	elif _selected== 1:
		get_parent().add_child(levelscreen.instantiate())
		queue_free()
	elif _selected== 2:
		get_tree().quit()
