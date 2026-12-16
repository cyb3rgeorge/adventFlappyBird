extends Node

@onready var player = $Player
@onready var borders = $Borders

func _process(delta: float) -> void:
	borders.position.x = player.position.x
