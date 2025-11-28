extends Area2D

signal collected

var is_revealed: bool = false
var is_collected: bool = false

@onready var sprite: Sprite2D = $Sprite2D
@onready var reveal_area: Area2D = $RevealArea
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready():
	body_entered.connect(_on_body_entered)
	reveal_area.body_entered.connect(_on_lantern_entered)
	reveal_area.body_exited.connect(_on_lantern_exited)
	# Start invisible
	modulate.a = 0.0

func _on_lantern_entered(body):
	if body.is_in_group("lantern_reveal"):
		is_revealed = true
		animation_player.play("reveal")

func _on_lantern_exited(body):
	if body.is_in_group("lantern_reveal"):
		is_revealed = false
		if not is_collected:
			animation_player.play_backwards("reveal")

func _on_body_entered(body):
	if body.is_in_group("player") and is_revealed and not is_collected:
		is_collected = true
		collected.emit()
		animation_player.play("collect")