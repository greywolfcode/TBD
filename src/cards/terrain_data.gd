extends Card_Data

var terrain: Array[Globals.TileType]
var width: int
var height: int

func _init(p_type: Globals.TileType, p_card_name: String, p_action_cost: int, p_terrain: Array[Globals.TileType], p_width: int, p_height: int) -> void:
	type = p_type
	card_name = p_card_name
	action_cost = p_action_cost
	terrain = p_terrain
	width = p_width
	height = p_height
