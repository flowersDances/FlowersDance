extends Node2D
class_name Pieces

## 初始化加载
func _ready():
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)
	GlobalSignals.boardManagerSignal.piece_position_update_signal.connect(_on_update_piece_pos_for_board)
	GlobalCommon.pieces = self ## 设置全局引用
# 接受信号添加棋子对象
func _on_add_pieces_child(pieceArr: Array[Piece]) -> void:
	for piece in pieceArr:  add_child(piece)
		
## 棋盘大小发生变化 更新棋子位置
func _on_update_piece_pos_for_board() -> void:
	for child in get_children():
		if child is Piece:
			child.position = GlobalCommon.get_world_position(child.board_position)
			child.scale = Vector2(GlobalCommon.board_scale, GlobalCommon.board_scale)

## 生成当前棋盘的FEN字符串
func get_fen_str() -> String:
	var fen_parts: Array[String] = []
	for row in range(GlobalCommon.board_rows): # 10行
		var empty_count: int = 0
		var row_str: String = ""
		for col in range(GlobalCommon.board_cols): # 9列
			var piece_found: bool = false
			for child in get_children():
				var piece: Piece = child as Piece
				if piece.board_position == Vector2i(col, row) and not piece.is_dead:
					if empty_count > 0:
						row_str += str(empty_count)
						empty_count = 0
					row_str += piece.fenChar
					piece_found = true
					break
			if not piece_found:
				empty_count += 1
		if empty_count > 0:
			row_str += str(empty_count)
		fen_parts.append(row_str)
	return "/".join(fen_parts)

## 根据棋盘位置获取对应的棋子
func get_piece_at_position(board_pos: Vector2i) -> Piece:
	for child in get_children():
		if child is Piece:
			var piece: Piece = child as Piece
			if piece and piece.board_position == board_pos:
				return piece
	return null