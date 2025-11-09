extends Node
class_name PikaFishClient

# var pikafish_process: Process
var engine_path: String
var is_ready: bool = false


var process_id: int = -1 # 进程id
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

	#启动进程
	var pipes = []
	process_id = OS.create_process(engine_path, [], true)
	if process_id == 0:
		emit_signal("engine_error", "启动引擎失败")
		return false
	print('启动引擎成功：', process_id)
	# 获取管道信息
	var temp_commands = "uci\nisready\n"
	var command_file = "res://PikafishEngine/command.txt"
	var file: FileAccess = FileAccess.open(command_file, FileAccess.WRITE)
	if file:
		file.store_string(temp_commands) # 指令存储到文件中
		file.close()
		print("创建临时指令文件：", command_file)
	else:
		emit_signal("engine_err", "指令文件创建失败")

	# 执行引擎
	var output := []
	var arguments := []
	send_commands_to_engine(["uci", "isready"])

	return true


func send_commands_to_engine(commands: PackedStringArray) -> void:
	print("向引擎发送命令...")
	var thread = Thread.new()
	thread.start(_execute_commands.bind(commands))


func _execute_commands(commands: PackedStringArray) -> void:
	var output := []
	var arguments := []

	var command_file="E:/MyProject/Godot/demo/ChineseChess/PikafishEngine/command.txt"
	var file = FileAccess.open(command_file, FileAccess.WRITE)
	if file:
		for command in commands:
			file.store_line(command)
		file.close()
	print("命令写入临时文件: ", command_file)

	var system_command = 'type "%s" | "%s"' % [command_file, engine_path]
	var exit_code = OS.execute("cmd", ["/c", system_command], output, true)

	## 标准执行
	## "uci", "isready", "quit" | & "E:\MyProject\Godot\demo\皮卡鱼 20250627\pikafish-avx2.exe"


	print("引擎退出代码:", exit_code)
	print("引擎输出：", output)

	# call_deferred("_process_engine_output", output)

func _process_engine_output(output: Array) -> void:
	for line in output:
		line = line.String()
		if line == "":
			continue
		print("引擎输出:", line)

		if line == "ulock":
			is_ready = true
			engine_ready.emit("engine_ready")
		elif line == "readok":
			print("引擎准备就绪")

func set_position(fen: String, moves: PackedStringArray = []) -> void:
	pass


func get_bast_moves(fen: String, think_time_ms: int=2000) -> String:
	return ""