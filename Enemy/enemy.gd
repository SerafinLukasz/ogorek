extends CharacterBody2D # Użyj KinematicBody2D w Godot 3

@export var movement_speed = 30.0 

var player = null

func _ready():

	var players_in_group = get_tree().get_nodes_in_group("Player")
	
	if players_in_group.size() > 0:
		player = players_in_group[0]
	else:
		
		print("Błąd: Nie znaleziono węzła w grupie 'Player'!")
		queue_free() 


func _physics_process(delta):
	
	if player and is_instance_valid(player):
		
		var direction = global_position.direction_to(player.global_position)
		
		velocity = direction * movement_speed
		
		move_and_slide()
	else:
		
		velocity = Vector2.ZERO
		move_and_slide()
