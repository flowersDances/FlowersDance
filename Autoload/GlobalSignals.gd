extends Node ## 全局信号

var boardManagerSignal:BoardManagerSignal
var boardSignal:BoardSignal
var pieceManagerSignal:PieceManagerSignal

func _ready() -> void:
	boardManagerSignal = BoardManagerSignal.new()
	boardSignal = BoardSignal.new()
	pieceManagerSignal = PieceManagerSignal.new()

## 棋盘信号
class BoardSignal:
	@warning_ignore("unused_signal")
	signal board_cell_changed_signal(cell_size:float) ## 棋盘网格大小
	@warning_ignore("unused_signal")
	signal board_origin_signal(origin:Vector2) ## 棋盘偏移
	@warning_ignore("unused_signal")
	signal board_scale_changed(scale:float) ## 棋盘缩放倍率
	@warning_ignore("unused_signal")
	signal board_grid_point_clicked(board_pos:Vector2i) ## 棋盘网格点被点击

## 棋盘管理类信号
class BoardManagerSignal:
	@warning_ignore("unused_signal")
	signal inited_pieces_signal(piece:Array[Piece]) ## 棋子初始化完成信号
	@warning_ignore("unused_signal")
	signal piece_position_update_signal() ## 更新棋子位置

## 棋子管理类信号
class PieceManagerSignal: 
	signal piece_selected_signal(piece:Piece) ## 棋子被选中信号