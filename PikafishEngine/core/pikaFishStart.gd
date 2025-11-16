extends Node
class_name PikaFishStart ## pikafish启动器

var pikaFishClientScript:Script =preload("res://PikafishEngine/core/pikaFishClient.gd")
var pikaFishClient: PikaFishClient

func _ready():
	GlobalSignals.boardManagerSignal.send_fen_string_signal.connect(_on_send_fen_string_signal)
	# 实例化PikaFishClient
	pikaFishClient = pikaFishClientScript.new("E:\\MyProject\\Godot\\demo\\ChineseChess\\PikafishEngine\\pikafish\\pikafish-avx2.exe")
	add_child(pikaFishClient)
	pikaFishClient.start_engine() ## 启动引擎

func _on_send_fen_string_signal(fen_str:String) -> void:
	print_debug("收到FEN字符串:", fen_str)
	pikaFishClient.set_position(fen_str,[])