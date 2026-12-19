extends Node

const card_data: String = "res://cards/data/cards.json" 

func load_cards() -> Array[Card_Data]: 
	var file_data: String = FileAccess.get_file_as_string(card_data)
	var json_data: Dictionary = JSON.parse_string(file_data)
	var cards: Array[Card_Data] = []
	
	for card in json_data["cards"]: #should always exist
		var count: int = card["count"]
		var card_name: String = card["name"]
		var action_cost: int = card["action_cost"]
		
		if card["type"] == "structure":
			var bonus_score_rules: Array[ScoreRules]
			var base_score: int = 0
			
			var placement_rules: Array[Globals.TileType]
			for placement_loc in card["placement"]["on"]:
				placement_rules.append(get_tile_from_letter(placement_loc))
			
			for rule in card["score_rules"]:
				
				var subject_include: Array[Globals.TileType]
				var subject_exclude: Array[Globals.TileType]
				
				var type = rule["type"]
				var points: int = rule["points"]
				if type == "base":
					base_score = points
					continue
				else:
					var range = rule["range"]
					var shape = rule["shape"]
					var max: int = rule["max"]
					
					var tile: Globals.TileType
					
					if "include" in rule["subject"].keys():
						for include_tile in rule["subject"]["include"]:
							subject_exclude.append(get_tile_from_letter(include_tile))
					elif "exclude" in rule["subject"].keys():
						for exclude_tile in rule["subject"]["exclude"]:
							subject_exclude.append(get_tile_from_letter(exclude_tile))
					
					bonus_score_rules.append(ScoreRules.new(type, subject_include, subject_exclude, points, range, shape, max))
			var new_card: StructureData = StructureData.new("structure", card_name, action_cost, placement_rules, base_score, bonus_score_rules)
			
			for num in range(0, count):
				cards.append(new_card.duplicate(true))
				
				
	return cards


func get_tile_from_letter(letter: String):
	match letter:
		"A":
			return Globals.TileType.AGRICULTURE
		"H":
			return Globals.TileType.HOUSING
		"P":
			return Globals.TileType.PRODUCTION
		"W":
			return Globals.TileType.WATER
		"G":
			return Globals.TileType.MEADOW
		"F":
			return Globals.TileType.FOREST
		"M":
			return Globals.TileType.MOUNTAIN
