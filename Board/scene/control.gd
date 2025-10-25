extends Control
@onready var red_score_value: Label = %RedScoreValue
@onready var black_score_value: Label = %BlackScoreValue

func _ready() -> void:
	GlobalSignals.label_update_change_score_signal.connect(_on_change_score_signal) #连接信号

## 更新分数
func _on_change_score_signal(turn:BoardCommon.TURN,score:int) -> void:
	match turn:
		BoardCommon.TURN.BLACK:
			black_score_value.text=str(score)
		BoardCommon.TURN.RED:
			red_score_value.text=str(score)
