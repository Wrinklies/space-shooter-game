class_name SpaceShip extends CharacterBody2D
@onready var barrel : Node2D = $barrel
var direction : float = 0.0
var move_speed : float = 600.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move()
	pass
func _physics_process(delta: float) -> void:
	move_and_slide()

func shoot() -> void:
	var projectile = preload("res://scenes/projectile.tscn").instantiate()
	var script = load("res://scripts/laser.gd")
	projectile.set_script(script)
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = barrel.global_position

func move() -> void:
	direction = Input.get_action_strength("right") - Input.get_action_strength("left")
	velocity.x = direction * move_speed
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("space"):
		shoot()
		
