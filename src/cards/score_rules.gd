class_name ScoreRules

extends Node

var type: String
var subject: Array[Globals.TileType]
var points: int
var range: int
var shape: String
var max: int

func _init(p_type: String, p_subject: Array[Globals.TileType], p_points: int, p_range: int, p_shape: String, p_max: int) -> void:
	type = p_type
	subject = p_subject
	points = p_points
	range = p_range
	shape = p_shape
	max = p_max
