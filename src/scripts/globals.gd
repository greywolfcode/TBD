extends Node

enum TileType {
	FOREST,
	MEADOW,
	MOUNTAIN,
	WATER,
	AGRICULTURE,
	HOUSING,
	PRODUCTION,
	NONE
}

enum GameState {
	PLACING_TILE,
	SELECTING_CARD
}

@export var game_state: GameState = GameState.SELECTING_CARD

@export var grid_offset: Vector3 = Vector3(0, 0, 0)

@export var tiles: Dictionary[Vector2, TileType] = {
	Vector2(0, 0): TileType.MEADOW
}

@onready var deck: Array[Card_Data] = Load.load_cards()
