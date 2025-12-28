class_name SpaceShip extends CharacterBody2D

var direction : float = 0.0
var move_speed : float = 300.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = Input.get_action_strength("right") - Input.get_action_strength("left")
	velocity.x = direction * move_speed
	pass
func _physics_process(delta: float) -> void:
	move_and_slide()
