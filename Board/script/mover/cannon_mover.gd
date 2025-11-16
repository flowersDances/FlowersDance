extends Mover
class_name CannonMover ## 炮移动类

func move_piece(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	if !move_validate(form, to, piece): 
		return false
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece: to_piece.died()
	piece.move_to(to)
	return true

## 炮移动规则验证
func move_validate(form: Vector2i, to: Vector2i, piece: Piece) -> bool:
	# 检查是否没有移动
	if form == to:
		return false
	
	# 炮只能横向或纵向移动，不能斜走
	if form.x != to.x and form.y != to.y:
		return false
	
	# 检查目标位置是否有己方棋子
	var to_piece: Piece = GlobalCommon.pieces.get_piece_at_position(to)
	if to_piece and to_piece.side == piece.side:
		return false
	
	# 计算移动路径上的棋子数量
	var piece_count = 0
	
	if form.x == to.x:  # 纵向移动
		var start_y = min(form.y, to.y)
		var end_y = max(form.y, to.y)
		for y in range(start_y + 1, end_y):
			if GlobalCommon.pieces.get_piece_at_position(Vector2i(form.x, y)):
				piece_count += 1
	else:  # 横向移动
		var start_x = min(form.x, to.x)
		var end_x = max(form.x, to.x)
		for x in range(start_x + 1, end_x):
			if GlobalCommon.pieces.get_piece_at_position(Vector2i(x, form.y)):
				piece_count += 1
	
	# 炮的移动规则：
	# 如果目标位置没有棋子（移动），则路径上不能有棋子（piece_count == 0）
	# 如果目标位置有棋子（吃子），则路径上必须恰好有1个棋子作为炮架（piece_count == 1）
	if to_piece:  # 吃子
		return piece_count == 1
	else:  # 移动
		return piece_count == 0