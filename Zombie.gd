extends CharacterBody3D

@export var speed := 2.0
@export var detection_distance := 25.0

var player: Node3D
var gravity := 9.8

func _ready():
    player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    if player:
        var distance = global_position.distance_to(player.global_position)

        if distance < detection_distance:
            var direction = global_position.direction_to(player.global_position)
            direction.y = 0
            velocity.x = direction.x * speed
            velocity.z = direction.z * speed

    move_and_slide()
