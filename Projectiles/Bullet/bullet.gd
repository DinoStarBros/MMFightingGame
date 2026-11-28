extends Projectile

func _ready() -> void:
	pass
	hitbox.Hit.connect(_on_hit)

func _physics_process(delta: float) -> void:
	move(delta)
