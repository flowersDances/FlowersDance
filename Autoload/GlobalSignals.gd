extends Node ## 全局信号

var boardManagerSignal:BoardManagerSignal

func _ready() -> void:
	boardManagerSignal=BoardManagerSignal.new()

## 棋盘管理类信号
class BoardManagerSignal:
	signal inited_pieces_signal(Array) ## 棋子初始化完成信号
