extends MarginContainer
const levelscreen = preload("res://node.tscn")
const uns= preload ("res://images/leveluns.png")
const unsl= preload ("res://images/leveluns_locked.png")
const s= preload ("res://images/levels.png")
const sl= preload ("res://images/levels_locked.png")
@onready var level_zero = $CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer/CenterContainer/Sprite2D
@onready var level_one =$CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer/CenterContainer2/Sprite2D
@onready var level_two = $CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer/CenterContainer3/Sprite2D
@onready var level_three =$CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer2/CenterContainer/Sprite2D
@onready var level_four= $CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer2/CenterContainer2/Sprite2D
@onready var level_five= $CenterContainer/VBoxContainer/CenterContainer2/VBoxContainer/HBoxContainer2/CenterContainer3/Sprite2D
var selected = 0
var levelsunl= []
var levelsl= []

func _ready():
	if Global.unlocked==0:
		levelsunl= [level_zero]
		levelsl= [level_one, level_two, level_three, level_four, level_five]
	elif Global.unlocked==1:
		levelsunl= [level_zero, level_one]
		levelsl= [level_two, level_three, level_four, level_five]
	elif Global.unlocked==2:
		levelsunl= [level_zero, level_one, level_two]
		levelsl= [level_three, level_four, level_five]
	elif Global.unlocked==3:
		levelsunl= [level_zero, level_one, level_two, level_three]
		levelsl= [level_four, level_five]
	elif Global.unlocked==4:
		levelsunl= [level_zero, level_one, level_two, level_three, level_four]
		levelsl= [level_five]
	elif Global.unlocked==5:
		levelsunl= [level_zero, level_one, level_two, level_three, level_four, level_five]
		
	
	select(0)
func _process(delta):
	if Input.is_action_just_pressed("ui_right") and selected<=5:
		selected += 1
		select(selected)
	if Input.is_action_just_pressed("ui_left") and selected>=1:
		selected -= 1
		select(selected)
	#elif Input.is_action_just_pressed("ui_accept"):
		#selection_clicked(selected)
func select(_selected):
	for levels in levelsunl:
		levels.texture = uns
	for levels in levelsl:
		levels.texture = unsl
	if _selected == 0:
		level_zero.texture=s
	elif _selected == 1:
		if Global.unlocked>=1:
			level_one.texture=s
		else:
			level_one.texture= sl
	elif _selected == 2:
		if Global.unlocked>=2:
			level_two.texture=s
		else:
			level_two.texture= sl
	elif _selected == 3:
		if Global.unlocked>=3:
			level_three.texture=s
		else:
			level_three.texture= sl
	elif _selected == 4:
		if Global.unlocked>=4:
			level_four.texture=s
		else:
			level_four.texture= sl
	elif _selected == 5:
		if Global.unlocked>=5:
			level_five.texture=s
		else:
			level_five.texture= sl
		
func selection_clicked(_selected):
	if _selected== 0:
		get_parent().add_child(level_zero.instantiate())
		queue_free()
	elif _selected== 1:
		get_parent().add_child(level_one.instantiate())
		queue_free()
	elif _selected== 2:
		get_tree().quit()
