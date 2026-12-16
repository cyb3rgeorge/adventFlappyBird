extends Node2D

signal scored

@onready var score_zone: Area2D = $ScoreZone
@onready var catch_zone: Area2D = $CatchZone

func _on_score_zone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		scored.emit()
		
func _on_catch_zone_body_entered(body: Node2D) -> void:
	if body.has_method("win"):
		body.win()
