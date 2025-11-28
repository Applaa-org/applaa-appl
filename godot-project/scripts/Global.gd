extends Node

var memories_found: int = 0
var total_memories: int = 0

func add_memory():
	memories_found += 1

func reset_game():
	memories_found = 0
	total_memories = 0