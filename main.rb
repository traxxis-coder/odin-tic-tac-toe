require_relative 'lib/play_game'

game = PlayGame.new_game
new_symbol = PlayGame.play_round('| X |')
game.update_board(new_symbol)
