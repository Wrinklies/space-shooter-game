class_name Projectile extends Node2D

var damage_points : float
var sprite : Texture


func _ready() -> void:
	$VisibleOnScreenNotifier2D.screen_exited.connect(_on_screen_exited)

func _on_screen_exited() -> void:
	queue_free()
