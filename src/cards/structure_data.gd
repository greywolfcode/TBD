class_name StructureData
 
extends Card_Data

var placement_rules: Array[Globals.TileType]
var base_score: int
var bonus_score_rules: Array[ScoreRules]

func _init(p_type: String, p_card_name: String, p_action_cost: int, p_placement_rules: Array[Globals.TileType], p_base_score: int, p_bonus_score_rules: Array[ScoreRules]) -> void:
	type = p_type
	card_name = p_card_name
	action_cost = p_action_cost
	placement_rules = p_placement_rules
	base_score = p_base_score
	bonus_score_rules = p_bonus_score_rules
