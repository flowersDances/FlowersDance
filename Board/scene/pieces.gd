extends Node2D
class_name Pieces


var piece_scecne:PackedScene # 预加载棋子场景实例
var piece:Piece # 棋子脚本实例

var init_board:Resource # 棋子初始布局资源
var init_board_data:Dictionary # 棋子初始布局数据
func _init():
	init_board =preload("res://Board/resource/normal_postion.json")
	piece_scecne = preload("res://Board/scene/piece.tscn")

## 初始化加载
func _ready():
	piece=piece_scecne.instantiate()
	init_board_data=init_board.get_data()
	print(init_board_data['red'][0])
