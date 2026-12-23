class_name ProjectileThrowable
extends ProjectileBased

func trigger(_projectile: Node2D, _thrower: Node2D, _hit_position: Vector2) -> void:
	push_warning("Override trigger() in a subclass.")
