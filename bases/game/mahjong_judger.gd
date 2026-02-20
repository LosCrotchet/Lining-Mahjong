extends Node
class_name MahjongJudger

const SUITS = ["m", "s", "p", "z"]

static var FAN_SPECIAL = [
	SevenShiftedPairs,
	ThirteenOrphans,
	
	PureTerminalChows,
	SevenPairs,
	GreaterHonorsAndKnittedTiles,
	LesserHonorsAndKnittedTiles,
	KnittedStraight
]

static var FAN_NORMAL = [
	BigFourWinds,
	BigThreeDragons,
	AllGreen,
	NineGates,
	
	AllTerminals,
	LittleFourWinds,
	LittleThreeDragons,
	AllHonors,
	FourConcealedPungs,
	
	QuadrupleChow,
	FourPureShiftedPungs,
	
	FourShiftedChows,
	AllTerminalsAndHonors,
	
	AllEvenPungs,
	FullFlush,
	PureTripleChow,
	PureShiftedPungs,
	UpperTiles,
	MiddleTiles,
	LowerTiles,
	
	PureStraight,
	ThreeSuitedTerminalChows,
	PureShiftedChows,
	AllFives,
	TriplePung,
	ThreeConcealedPungs,
	
	UpperFour,
	LowerFour,
	BigThreeWinds,
	
	MixedStraight,
	ReversibleTiles,
	MixedTripleChow,
	MixedShiftedPungs,
	
	HalfFlush,
	MixedShiftedChows,
	AllTypes,
	TwoDragonsPungs,
	
	OutsideHand,
	
	AllChows,
	DoublePung,
	TwoConcealedPungs,
	AllSimples,
	
	OneVoidedSuit,
	NoHonorTiles
]

static var FAN_RECALCULABLE = [
	DoublePung,
	TileHog,
	
	TwoTerminalChows,
	ShortStraight,
	MixedDoubleChow,
	PureDoubleChow
]

# 排除列表：[A, ...]的意思是，如果列表中存在A，则...里的番种会被去除
static var FAN_EXCLUSIVE = [
	[AllChows, NoHonorTiles],
	[AllSimples, NoHonorTiles],
	#[DragonPung, PungofTerminalsorHonors],
	#[PrevalentWind, PungofTerminalsorHonors],
	#[SeatWind, PungofTerminalsorHonors],
	
	[TwoDragonsPungs, DragonPung],
	
	[ReversibleTiles, OneVoidedSuit],
	[MixedTripleChow, MixedDoubleChow],
	
	[LesserHonorsAndKnittedTiles, AllTypes],
	[UpperFour, NoHonorTiles],
	[LowerFour, NoHonorTiles],
	#[BigThreeWinds, PungofTerminalsorHonors],
	
	[PureStraight, ShortStraight, TwoTerminalChows],
	[ThreeSuitedTerminalChows, AllChows, NoHonorTiles, MixedDoubleChow, TwoTerminalChows],
	[AllFives, AllSimples, NoHonorTiles],
	[ThreeConcealedPungs, TwoConcealedPungs],
	
	[GreaterHonorsAndKnittedTiles, LesserHonorsAndKnittedTiles, AllTypes],
	[AllEvenPungs, AllSimples, NoHonorTiles],
	[FullFlush, NoHonorTiles],
	[PureTripleChow, PureDoubleChow, PureShiftedPungs],
	[PureShiftedPungs, PureTripleChow],
	[LowerTiles, LowerFour, NoHonorTiles],
	[MiddleTiles, AllSimples, NoHonorTiles],
	[UpperTiles, UpperFour, NoHonorTiles],
	
	[AllTerminalsAndHonors, OutsideHand, PungofTerminalsorHonors],
	
	[QuadrupleChow, PureTripleChow, TileHog, PureDoubleChow],
	[FourPureShiftedPungs, PureShiftedPungs],
	
	[AllTerminals, AllTerminalsAndHonors, DoublePung, OutsideHand, NoHonorTiles, PungofTerminalsorHonors],
	[LittleFourWinds, BigThreeWinds, PungofTerminalsorHonors],
	[LittleThreeDragons, TwoDragonsPungs, PungofTerminalsorHonors],
	[AllHonors, AllTerminalsAndHonors],
	[PureTerminalChows, SevenPairs, FullFlush, AllChows, NoHonorTiles, PureDoubleChow, TwoTerminalChows],
	[FourConcealedPungs, ThreeConcealedPungs],
	
	[SevenShiftedPairs, SevenPairs, FullFlush, NoHonorTiles],
	[BigFourWinds, BigThreeWinds, PungofTerminalsorHonors, PrevalentWind, SeatWind],
	[BigThreeDragons, TwoDragonsPungs, DragonPung, PungofTerminalsorHonors],
	[NineGates, FullFlush, NoHonorTiles],
	[AllGreen, HalfFlush],
	[ThirteenOrphans, AllTypes, AllTerminalsAndHonors]
	
]

static func wait_for(hand:Array, prevalent:int = -1, seat:int = -1):
	if len(hand) != 13:
		return []
	var result = []
	for s in SUITS:
		for i in range(9):
			if s == 'z' and i > 6:
				break
			var the_tile = str(i+1) + s
			if hand.count(the_tile) == 4:
				continue
			hand.append(the_tile)
			var res = judge(hand.duplicate(), prevalent, seat)
			if res != []:
				result.append([the_tile, res.duplicate()])
			hand.pop_back()
	return result

static func judge(hand:Array, prevalent:int = -1, seat:int = -1):
	if len(hand) != 14:
		return []
	hand.sort_custom(cmp)
	
	var result = []
	
	# 特殊和牌方式
	
	for fan in FAN_SPECIAL:
		if fan.judge(hand):
			result.append([fan.name, fan.point, 1])
	
	# 预筛选
	
	if result == [] and not is_legal_hand(hand):
		return []
	
	# 正常和牌方式
	
	for fan in FAN_NORMAL:
		if fan.judge(hand):
			result.append([fan.name, fan.point, 1])
	
	# 可复计番种
	for fan in FAN_RECALCULABLE:
		var res = fan.judge(hand)
		if res != 0:
			result.append([fan.name, fan.point, res])
	
	# 圈风刻、门风刻与幺九刻
	if PrevalentWind.judge(hand, prevalent):
		result.append([PrevalentWind.name, PrevalentWind.point, 1])
	if SeatWind.judge(hand, seat):
		result.append([SeatWind.name, SeatWind.point, 1])
	var _res = PungofTerminalsorHonors.judge(hand, prevalent, seat)
	if _res != 0:
		result.append([PungofTerminalsorHonors.name, PungofTerminalsorHonors.point, _res])
	
	# 过滤排除列表
	
	for lst in FAN_EXCLUSIVE:
		var fan = lst[0]
		for k in range(1, 5):
			if [fan.name, fan.point, k] in result:
				var i = len(result)-1
				while i > -1:
					for j in range(1, len(lst)):
						if result[i][0] == lst[j].name:
							result.remove_at(i)
							if i == len(result):
								i -= 1
					i -= 1
				break
	
	'''
	# 
	if .judge(hand):
		result.append([.name, .point])
	'''
	# 无番和
	if result == []:
		result.append([ChickenHand.name, ChickenHand.point, 1])
	
	result.sort_custom(fan_cmp)
	
	return result

static func fan_cmp(a, b):
	return a[1] > b[1]
	
static func cmp(a, b):
	var pa = int(a[0]) + SUITS.find(a[1])*10
	var pb = int(b[0]) + SUITS.find(b[1])*10
	return pa < pb


# 将手牌转换为 ID 数组并进行 3x4+2 判定
static func is_legal_hand(hand: Array) -> bool:
	if hand.size() != 14:
		return false
	
	# 1. 构建频次数组 (Size 34)，避免重复字符串比对
	var counts = PackedInt32Array()
	counts.resize(34)
	counts.fill(0)
	
	for tile in hand:
		counts[_tile_to_id(tile)] += 1
		
	# 2. 遍历每一个可能是雀头的牌
	for i in range(34):
		if counts[i] >= 2:
			counts[i] -= 2 # 假设 i 是雀头
			if _check_3x4(counts, 12): 
				return true # 找到一种合法拆分即返回
			counts[i] += 2 # 回溯
			
	return false

# 递归拆解面子（面子判定）
static func _check_3x4(counts: PackedInt32Array, remaining: int) -> bool:
	if remaining == 0: return true
	
	# 找到当前第一张存在的牌
	var first = -1
	for i in range(34):
		if counts[i] > 0:
			first = i
			break
	
	# 尝试作为刻子 (AAA)
	if counts[first] >= 3:
		counts[first] -= 3
		if _check_3x4(counts, remaining - 3): return true
		counts[first] += 3 # 回溯
	
	# 尝试作为顺子 (ABC)
	# 前提：不是字牌 (ID < 27)，且当前牌不是该花色的 8 或 9 (first % 9 <= 6)
	if first < 27 and first % 9 <= 6:
		if counts[first+1] > 0 and counts[first+2] > 0:
			counts[first] -= 1
			counts[first+1] -= 1
			counts[first+2] -= 1
			if _check_3x4(counts, remaining - 3): return true
			counts[first] += 1
			counts[first+1] += 1
			counts[first+2] += 1
			
	return false

static func _tile_to_id(tile: String) -> int:
	var val = tile.to_int() - 1
	match tile[1]:
		'm': return val
		's': return val + 9
		'p': return val + 18
		'z': return val + 27
	return -1
