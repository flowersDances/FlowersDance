extends Node
class_name BoardManager ## 棋盘管理器

var init_board: Resource # 棋子初始布局资源
var init_board_data: Dictionary # 棋子初始布局数据

var piece_scene: PackedScene ## 棋子场景

var init_board_fen_pos: String = ""

func _init():
	init_board = preload("res://Board/resource/normal_postion.json")
	piece_scene = preload("res://Board/scene/piece.tscn")

func _ready() -> void:
	init_board_data = init_board.get_data() # 获取json棋盘数据
	init_chess_board()

## 初始化棋盘
func init_chess_board() -> void:
	var pieces := _add_pieces_child()
	GlobalSignals.boardManagerSignal.inited_pieces_signal.emit(pieces)
	print('棋盘数据加载完成')

# 添加棋子 初始化棋子属性
func _add_pieces_child() -> Array[Piece]:
	var pieces: Array[Piece] = []
	var sideArr: Array[String] = ['red', 'black']
	for sideStr in sideArr:
		for pieceItem in init_board_data[sideStr]:
			var typeStr: String = pieceItem['type'] # 棋子类型
			var x: int = int(pieceItem['position'][0])
			var y: int = int(pieceItem['position'][1])
			var pos: Vector2i = Vector2i(x, y) # 棋子位置

			var piece: Piece = piece_scene.instantiate() # 实例化棋子
			piece.board_position = pos # 设定棋子位置
			piece.position = GlobalCommon.get_world_position(pos) # 设定位置
			piece.side = PieceEnum.Side.values()[PieceEnum.sideIndex(sideStr)] # 阵容
			piece.piece_type = PieceEnum.Type.values()[PieceEnum.typeIndex(typeStr)] # 类型
			piece.fenChar = PieceEnum.fenToPieceType(piece.piece_type)
			# 添加偏移量
			piece.position = piece.position
			piece.fenChar= PieceEnum.fenToPieceType(piece.piece_type)
			piece.get_pos_code() # 计算位置编码
			pieces.append(piece)
	
	# 获取添加完后的棋子fen字符串
	init_board_fen_pos = generateFEN(pieces)
	print("初始FEN位置字符串：", init_board_fen_pos)
	return pieces


func generateFEN(pieces: Array[Piece]) -> String:
	var fen: String = ""
	# 按位置编码排序
	pieces.sort_custom(func(a: Piece, b: Piece) -> int:
		return a.pos_code - b.pos_code
	)
	for x in GlobalCommon.board_rows:
		for y in GlobalCommon.board_cols:
			# 查询该位置是否有棋子
			var tarPiece:Piece = GlobalCommon.find_piece_by_board_pos(x, y, pieces)
			if tarPiece:
				fen += tarPiece.fenChar
			else:
				fen += '1' # 空格用1表示
	return fen

