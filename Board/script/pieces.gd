extends Node2D
class_name Pieces

var piece_scecne:PackedScene # 预加载棋子场景实例
var piece:Piece # 棋子脚本实例

func _init():
	piece_scecne = preload("res://Board/scene/piece.tscn")

## 初始化加载
func _ready():
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)
	# piece=piece_scecne.instantiate()


func _on_add_pieces_child(pieceArr:Array[Piece]) -> void:
	for piece in pieceArr:
		add_child(piece)
