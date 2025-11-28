extends Node2D

@onready var memories_label: Label = $UI/MemoriesLabel

func _ready():
	Global.reset_game()
	var memories = get_tree().get_nodes_in_group("memory_fragment")
	Global.total_memories = memories.size()
	
	for memory in memories:
		memory.collected.connect(_on_memory_collected)
	
	update_ui()

func _on_memory_collected():
	Global.add_memory()
	update_ui()
	
	if Global.memories_found >= Global.total_memories:
		get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

func update_ui():
	memories_label.text = "Memories Found: %d / %d" % [Global.memories_found, Global.total_memories]