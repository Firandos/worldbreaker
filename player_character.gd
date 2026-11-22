extends CharacterBody2D

@onready var animation_player = self.get_node("AnimationPlayer")

@export_range(0,1000) var speed = 60
var face_direction = "forward"
var animation_to_play = "forward_still"

func _ready():
	animation_player.stop()
	animation_player.play(animation_to_play)

func _physics_process(_delta: float) -> void:
	get_player_input()
	move_and_slide()

func get_player_input() -> void:
	var vector := Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	if Input.is_action_pressed("ui_left"):
		face_direction = "left"
	if Input.is_action_pressed("ui_right"):
		face_direction = "right"
	if Input.is_action_pressed("ui_up"):
		face_direction = "away"
	if Input.is_action_pressed("ui_down"):
		face_direction = "forward"
	velocity = vector * speed
	if velocity:
		animation_to_play = face_direction + "_" + "walking"
	else:
		animation_to_play = face_direction + "_" + "still"
	animation_player.play(animation_to_play)
		
