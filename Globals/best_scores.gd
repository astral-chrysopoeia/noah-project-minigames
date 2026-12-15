extends Node

var breakout_highscore = 0
var snake_highscore = 0
var asteroids_highscore = 0

var snake_highscores: Dictionary[String, Variant] = {
	"Score_1": ["SSS", 0],
	"Score_2": ["SSS", 0],
	"Score_3": ["SSS", 0],
	"Score_4": ["SSS", 0],
	"Score_5": ["SSS", 0],
	"Score_6": ["SSS", 0],
	"Score_7": ["SSS", 0],
	"Score_8": ["SSS", 0],
	"Score_9": ["SSS", 0],
	"Score_10": ["SSS", 0]
}

var breakout_highscores: Dictionary[String, Variant] = {
	"Score_1": ["BBB", 0],
	"Score_2": ["BBB", 0],
	"Score_3": ["BBB", 0],
	"Score_4": ["BBB", 0],
	"Score_5": ["BBB", 0],
	"Score_6": ["BBB", 0],
	"Score_7": ["BBB", 0],
	"Score_8": ["BBB", 0],
	"Score_9": ["BBB", 0],
	"Score_10": ["BBB", 0]
}

var asteroids_highscores: Dictionary[String, Variant] = {
	"Score_1": ["AAA", 0],
	"Score_2": ["AAA", 0],
	"Score_3": ["AAA", 0],
	"Score_4": ["AAA", 0],
	"Score_5": ["AAA", 0],
	"Score_6": ["AAA", 0],
	"Score_7": ["AAA", 0],
	"Score_8": ["AAA", 0],
	"Score_9": ["AAA", 0],
	"Score_10": ["AAA", 0]
}

func update_highscore(game: String, new_score: int, board: Control):
	var highscores
	match game:
		"snake":
			highscores = snake_highscores
		"breakout":
			highscores = breakout_highscores
		"asteroids":
			highscores = asteroids_highscores
	var prev_score = ["", 0]
	var next_score = ["", new_score]
	var cascading = false
	for score in highscores:
		if not cascading:
			if new_score >= highscores[score][1]:
				next_score[0] = board.get_player_name()
				prev_score = highscores[score]
				highscores[score] = next_score
				next_score = prev_score
				cascading = true
		else:
			prev_score = highscores[score]
			highscores[score] = next_score
			next_score = prev_score
