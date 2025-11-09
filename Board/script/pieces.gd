extends Node2D
class_name Pieces

## 初始化加载
func _ready():
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)

## 接受信号添加棋子对象
func _on_add_pieces_child(pieceArr:Array[Piece]) -> void:
	for piece in pieceArr: add_child(piece)
		
