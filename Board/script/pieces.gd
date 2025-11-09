extends Node2D
class_name Pieces

## 初始化加载
func _ready():
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)
	GlobalSignals.boardManagerSignal.piece_position_update_signal.connect(_on_update_piece_pos_for_board)

# 接受信号添加棋子对象
func _on_add_pieces_child(pieceArr:Array[Piece]) -> void:
	for piece in pieceArr: add_child(piece)
		
# 棋盘大小发生变化 更新棋子位置
func _on_update_piece_pos_for_board() -> void:
	for child in get_children():
		if child is Piece:
			child.position=GlobalCommon.get_world_position(child.board_position)
			child.scale=Vector2(GlobalCommon.board_scale,GlobalCommon.board_scale)
