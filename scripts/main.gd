extends Node

const towers_scene = preload("res://scenes/towers.tscn")

const SPACING = 450.0

const SPAWN_AHEAD = 1500.0

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_tower_x = 900.0
var tower_list = []

var score = 0
var game_over = false
var can_restart = false


@onready var player = $Player/Player
@onready var borders = $Borders
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel

func _ready() -> void:
	player.died.connect(_on_player_died)
	player.caught.connect(_on_caught)
	
	score_label.text = str(score) + "/" + str(Global.highScore) + "//" +str(Global.caught)
	
	
func _process(delta: float) -> void:
	borders.position.x = player.position.x
	
	if player.started and not game_over:
		message_label.hide()
		
	while next_tower_x < player.position.x + SPAWN_AHEAD:
		spawn_towers(next_tower_x)
		next_tower_x += SPACING

	if tower_list.size() > 0 and tower_list[0].position.x < player.position.x - 1000.0:
		tower_list.pop_front().queue_free()
		
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()


func spawn_towers(x: float) -> void:
	var towers = towers_scene.instantiate()
	towers.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	towers.scored.connect(_on_scored)
	
	add_child(towers)
	tower_list.append(towers)


func _on_scored() -> void:
	$UI/AudioStreamPlayer2D.play()
	score += 1
	score_label.text = str(score) + "/" + str(Global.highScore) + "//" +str(Global.caught)

func _on_caught() -> void:
	$UI/AudioStreamPlayer2D.play()
	Global.caught += 1
	game_over = true
	message_label.text = "A gift for space nerds,\nothers tho..."
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true

func _on_player_died() -> void:
	if score > Global.highScore:
		Global.highScore = score
	game_over = true
	message_label.text = "Starship Santa has had an anomaly :("
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
