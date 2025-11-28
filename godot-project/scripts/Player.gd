extends CharacterBody2D

const SPEED: float = 150.0

@onready var lantern_light: PointLight2D = $LanternLight
@onready var lantern_reveal_area: Area2D = $LanternRevealArea
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready():
	lantern_light.enabled = false
	lantern_reveal_area.monitoring = false
	animation_player.play("idle")

func _physics_process(_delta: float):
	handle_input()
	move_and_slide()
	update_animation()

func handle_input():
	# Lantern mechanic
	if Input.is_action_pressed("use_lantern"):
		lantern_light.enabled = true
		lantern_reveal_area.monitoring = true
	else:
		lantern_light.enabled = false
		lantern_reveal_area.monitoring = false

	# Movement
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED

func update_animation():
	if velocity.length() > 0:
		animation_player.play("walk")
	else:
		animation_player.play("idle")