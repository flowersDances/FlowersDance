extends Node2D
class_name Pieces

var children: Array[Piece] = [] ## 棋子对象数组

## 初始化加载
func _ready():
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)
	GlobalSignals.boardManagerSignal.piece_position_update_signal.connect(_on_update_piece_pos_for_board)

# 接受信号添加棋子对象
func _on_add_pieces_child(pieceArr: Array[Piece]) -> void:
	children.clear()
	for piece in pieceArr: 
		add_child(piece)
		children.append(piece)
	# 生成FEN字符串
	handle_fen_char(pieceArr)
		
# 棋盘大小发生变化 更新棋子位置
func _on_update_piece_pos_for_board() -> void:
	children.clear()
	for child in get_children():
		if child is Piece:
			child.position = GlobalCommon.get_world_position(child.board_position)
			child.scale = Vector2(GlobalCommon.board_scale, GlobalCommon.board_scale)
			children.append(child)


func initFenStr()->String: # rnbakabnr/9/1c5c1/p1p1p1p1p/9/9/P1P1P1P1P/1C5C1/9/RNBAKABNR
	var fenStr:String=""
	for x in GlobalCommon.board_rows:
		if x!=0 or x!= GlobalCommon.board_rows: fenStr+="/"
		for y in GlobalCommon.board_cols:
			fenStr+= "1"		
	return fenStr



func handle_fen_char(pieceArr: Array[Piece]) -> void:
	var newStr:String=""

	for x in range(0,9):
		newStr+="/" if x>0 else ""
		for y in range(0,8):
			var index := pieceArr.find_custom(func(piece:Piece)->bool:
				return piece.pos_code==x*y+x
			)
			if index!=-1:
				var piece:Piece=pieceArr[index]
				newStr+=piece.fen_char
			else:
				newStr+=""
	print("生成FEN字符串:", newStr)
