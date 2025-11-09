extends Node ## 全局信号

var boardManagerSignal:BoardManagerSignal
var boardSignal:BoardSignal

func _ready() -> void:
	boardManagerSignal = BoardManagerSignal.new()
	boardSignal = BoardSignal.new()

## 棋盘信号
class BoardSignal:
	signal board_cell_changed_signal(cell_size:float) ## 棋盘网格大小
	signal board_origin_signal(origin:Vector2) ## 棋盘偏移
	signal board_scale_changed(scale:float) ## 棋盘缩放倍率

## 棋盘管理类信号
class BoardManagerSignal:
	signal inited_pieces_signal(piece:Array[Piece]) ## 棋子初始化完成信号
	signal piece_position_update_signal() ## 更新棋子位置
