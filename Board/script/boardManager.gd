extends Node
class_name BoardManager ## 棋盘管理器

var init_board:Resource # 棋子初始布局资源
var init_board_data:Dictionary # 棋子初始布局数据

func _init():
    init_board =preload("res://Board/resource/normal_postion.json")

func _ready() -> void:
    init_board_data=init_board.get_data() # 获取json棋盘数据
    print('棋盘数据加载完成')