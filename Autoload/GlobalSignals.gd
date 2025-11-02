extends Node ## 全局信号

var draw_signals:DrawSignals

func _ready() -> void:
    draw_signals=DrawSignals.new()

class DrawSignals:
    signal ready ## 准备信号
    signal draw ## 绘制信号