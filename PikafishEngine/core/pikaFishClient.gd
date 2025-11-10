extends Node
class_name PikaFishClient

# var pikafish_process: Process
var engine_path: String
var is_ready: bool = false


var process_id: int = -1 ## 进程id
var read_stdout: FileAccess
var write_stdin: FileAccess
var read_stdeer: FileAccess

signal engine_ready()
signal engine_error(message)

func _init(path: String) -> void:
	engine_path = path

## 启动引擎
func start_engine() -> bool:
	print('启动引擎：', engine_path)

	if not FileAccess.file_exists(engine_path):
		emit_signal("engine_error", "引擎文件不存在：", engine_path)
		return false

	#TODO 非windows平台

	process_id = OS.create_process(engine_path, [], false)
	if process_id == 0:
		emit_signal("engine_error", "启动引擎失败")
		return false
	print('启动引擎成功：', process_id)
	# 执行引擎
	send_commands_to_engine(["uci", "isready"])
	return true


func send_commands_to_engine(commands: PackedStringArray) -> void:
	print("向引擎发送命令...")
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
	print("命令写入临时文件: ", command_file)

	var system_command = 'type %s | %s' % [command_file, engine_path]
	print("执行系统命令: ", system_command)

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
				print("UCI协议握手完成")
				engine_ready.emit("engine_ready")
			elif line == "readyok":
				print("引擎准备就绪")


func set_position(fen: String, moves: PackedStringArray = []) -> void:
	pass


func get_bast_moves(fen: String, think_time_ms: int=2000) -> String:
	return ""