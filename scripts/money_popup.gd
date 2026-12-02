extends Label

func popup(amount: float, start_pos: Vector2):
	text = "$ %.2f" % amount
	global_position = start_pos
	
	var tween = create_tween().set_parallel(true)
	
	tween.tween_property(self, "position:y", position.y - 50, 0.6)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		
	tween.tween_property(self, "modulate:a", 0.0, 0.6)\
		.set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
		
	tween.chain().tween_callback(queue_free)
