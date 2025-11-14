extends Mover
class_name GeneralMover ## 将军移动类

func move_piece(form: Vector2i, to: Vector2i,piece:Piece) -> void:
	print("将军移动")

## 将军移动规则验证
func move_validate(form: Vector2i, to: Vector2i,piece:Piece) -> bool:
	return false