extends Node2D

@export var comet_scene: PackedScene

@onready var theme = $theme
# Called when the node enters the scene tree for the first time.
func _ready():
	theme.play()
func _process(delta):
	if !theme.is_playing():
		theme.play()
