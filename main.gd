extends Node2D

const BOARD:PackedScene = preload("res://Board/scene/board.tscn") ## 棋盘场景
const BOARD_MANAGER:PackedScene = preload("res://Board/scene/board_manager.tscn") ## 棋盘管理器场景
const PIKAFISH_START:Script = preload("res://PikafishEngine/core/pikaFishStart.gd") ## pikafish启动器

func _ready() -> void:
	add_child(BOARD.instantiate())
	add_child(BOARD_MANAGER.instantiate())
	add_child(PIKAFISH_START.new())
