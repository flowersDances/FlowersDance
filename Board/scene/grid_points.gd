extends Node2D

@onready var empty_point_resource:PackedScene=preload("res://Board/scene/grid_point.tscn")
var empty_count:Point

func _ready() -> void:
	GlobalSignals.boardManagerSignal.inited_pieces_signal.connect(_on_add_pieces_child)

func _on_add_pieces_child(pieceArr: Array[Piece]) ->void:
	print_debug("网格脚本收到消息")
	# 棋盘添加可以点击的点
	for x in GlobalCommon.board_cols:
		for y in GlobalCommon.board_rows:
			empty_count=empty_point_resource.instantiate()
			add_child(empty_count)
			empty_count.board_position=Vector2i(x,y)
			empty_count.position=GlobalCommon.get_world_position(Vector2i(x,y))
