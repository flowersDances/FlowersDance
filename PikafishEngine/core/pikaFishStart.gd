extends Node
class_name PikaFishStart ## pikafish启动器

var pikaFishClientScript:Script =preload("res://PikafishEngine/core/pikaFishClient.gd")
var pikaFishClient: PikaFishClient

func _ready():
	# 实例化PikaFishClient
	pikaFishClient = pikaFishClientScript.new("E:\\MyProject\\Godot\\demo\\ChineseChess\\PikafishEngine\\pikafish\\pikafish-avx2.exe")
	add_child(pikaFishClient)
	pikaFishClient.start_engine() ## 启动引擎

