extends Node2D

const BOARD = preload("uid://fmixfrj7nxqm") ## 棋盘场景

func _ready() -> void:
	add_child(BOARD.instantiate())
