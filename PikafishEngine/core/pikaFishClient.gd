extends Node
class_name PikaFishClient
## 引擎地址
var engine_path: String
## 引擎是否就绪
var is_ready: bool = false

var process_id: int = -1 ## 进程id

signal engine_ready()
signal engine_error(message)

func _init(path: String) -> void:
	engine_path = path

## 启动引擎
func start_engine() -> bool:
	print_debug('启动引擎：', engine_path)

	if not FileAccess.file_exists(engine_path):
		emit_signal("engine_error", "引擎文件不存在：", engine_path)
		return false

	#TODO 非windows平台
	process_id = OS.create_process(engine_path, [], false)
	if process_id == 0:
		emit_signal("engine_error", "启动引擎失败")
		return false
	print_debug('启动引擎成功：', process_id)
	# 执行引擎
	send_commands_to_engine(["uci", "isready"])
	return true


func send_commands_to_engine(commands: PackedStringArray) -> void:
	print_debug("向引擎发送命令...")
	var thread = Thread.new()
	thread.start(_execute_commands.bind(commands))


func _execute_commands(commands: PackedStringArray) -> void:
	var output := []
	var command_file="E:\\MyProject\\Godot\\demo\\ChineseChess\\PikafishEngine\\command.txt"

	var file = FileAccess.open(command_file, FileAccess.WRITE)
	if file:
		for command in commands:
			file.store_line(command)
		file.close()
	print_debug("命令写入临时文件: ", command_file)

	var system_command = 'type %s | %s' % [command_file, engine_path]
	print_debug("执行系统命令: ", system_command)

	OS.execute("cmd", ["/c", system_command], output, true) # 最后一个参数表示打印错误打印输出

	# 空闲调用打印引擎输出
	call_deferred("_process_engine_output", output)

## 引擎输出处理
func _process_engine_output(output: Array) -> void:
	for chunk in output:
		var lines = chunk.strip_edges().split("\n")

		for raw_line in lines:
			var line = raw_line.strip_edges().replace("\r", "")
			if line == "":
				continue
			print("引擎输出:", line)

			if line == "uciok":
				is_ready = true
				print_debug("UCI协议握手完成")
				engine_ready.emit("engine_ready")
			elif line == "readyok":
				print_debug("引擎准备就绪")


func set_position(fen: String, moves: PackedStringArray = []) -> void:
	execute_pikafish_one_time(fen)

func get_bast_moves(fen: String, think_time_ms: int=2000) -> String:
	return ""


func execute_pikafish_one_time(fen: String) -> String:
	var commands = "position rheakaehr/9/1c5c1/p1p1p1p1p/9/8P/P1P1P1P2/1C5C1/9/RHEAKAEHR w - - 0 0\ngo movetime 3000\nquit\n"
	# 创建临时命令文件
	var command_file="E:\\MyProject\\Godot\\demo\\ChineseChess\\PikafishEngine\\command.txt"
	var file = FileAccess.open(command_file, FileAccess.WRITE)
	if file:
		file.store_line(commands)
		file.close()
	
	# 一次性执行所有命令
	var output = []
	var args = ["/c", "type", command_file, "|", engine_path]
	var error = OS.execute("cmd", args, output, true, true)
	
	print('输出',output)
	return ""