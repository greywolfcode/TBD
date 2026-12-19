class_name ScoreRules

extends Node

var type: String
var subject_include: Array[Globals.TileType]
var subject_exclude: Array[Globals.TileType]
var points: int
var range: int
var shape: String
var max: int

func _init(p_type: String, p_subject_include: Array[Globals.TileType], p_subject_exclude: Array[Globals.TileType], p_points: int, p_range: int, p_shape: String, p_max: int) -> void:
	type = p_type
	subject_include = p_subject_include
	subject_exclude = p_subject_exclude
	points = p_points
	range = p_range
	shape = p_shape
	max = p_max
