extends Panel

@onready var score_detail_label: Label = $ScoreDetailLabel
var sum = 0
var index = 0

func clear():
	score_detail_label.text = ""
	sum = 0
	index = 0

func update_one():
	if len(TileManager.map_result) == 0:
		return
	if index == 0:
		score_detail_label.text = ""
	if index >= len(TileManager.map_result[0][1]):
		$UpdateTimer.stop()
		update_over()
		return
	
	$Bubble.pitch_scale = 1 + index * 0.2
	$Bubble.play()
	
	var item = TileManager.map_result[0][1][index]
	score_detail_label.text += "\n"
	score_detail_label.text += "%6d 番  %s" % [item[1]*item[2], item[0] + (("×%d"%item[2]) if item[2] > 1 else "")]
	sum += item[1] * item[2]
	index += 1

func update_over():
	$Bubble.pitch_scale = 1 + index * 0.2
	$Bubble.play()
	
	score_detail_label.text += "\n"
	score_detail_label.text += "=%5d 番" % sum
	
	sum = 0
	index = 0
	
	EventBus.HuPlayedOver.emit()
	#TileManager.continue_to_hu()
