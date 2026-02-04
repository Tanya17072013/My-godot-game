extends Node2D
@onready var stay_fireflies = $CharacterBody2D/AnimatedSprite2D/GPUParticles2D
@onready var fly_node = $FlyFirefliesNode

var fly_active = false
var control_speed = 100
var fly_sprites = []
var fly_count = 25

func split_fireflies():
	if fly_active:
		return
	fly_active = true
	var player_pos = $CharacterBody2D/AnimatedSprite2D.global_position
	for i in range(fly_count):
		var f = Sprite2D.new()
		var tex = GradientTexture2D.new()
		var grad = Gradient.new()
		grad.colors = [Color(1, 1, 0.6, 1), Color(1, 0.8, 0.2, 0.6), Color(1, 0.5, 0, 0)] # светло-жёлтый → оранжевый
		grad.offsets = [0.0, 0.4, 1.0]
		tex.gradient = grad
		tex.width = 9
		tex.height = 9
		f.texture = tex
		
		# Размер спрайта
		f.scale = Vector2(2, 2)
		f.global_position = player_pos
		
		# Случайное смещение, чтобы шарики не накладывались
		var radius = 200
		var angle = randf() * TAU
		var offset = Vector2(cos(angle), sin(angle)) * randf_range(80, radius)
		f.global_position += offset
		fly_node.add_child(f)
		fly_sprites.append(f)
		


func _process(delta):
	if  fly_active and fly_sprites.size() > 0:
		var direction = Vector2.ZERO
		if Input.is_action_pressed("ui_right"):
			direction.x += 1
		if Input.is_action_pressed("ui_left"):
			direction.x -= 1
		if Input.is_action_pressed("ui_up"):
			direction.y -= 1
		if Input.is_action_pressed("ui_down"):
			direction.y += 1
			
		if direction != Vector2.ZERO:
			direction = direction.normalized()
		
		for f in fly_sprites:
			var jitter = Vector2(randf_range(-30,30), randf_range(-30,30))
			f.global_position += direction * control_speed * delta + jitter * delta
			
func _input(event):
	if event.is_action_pressed("ui_accept") and not fly_active:
		split_fireflies()
		

	
