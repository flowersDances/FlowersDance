extends Node
class_name PikaFishStart ## pikafish启动器

var pikafish

func _ready():
	pikafish = PikafishClient.new("res:/")
	pass

