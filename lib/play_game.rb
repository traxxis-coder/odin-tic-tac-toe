require_relative 'game_board'
require_relative 'symbol'

# This module contains methods needed to run a game of tic-tac-toe
module PlayGame
  def self.new_game
    XsAndOs.reset
    GameBoard.new
  end

  def self.play_round(symbol)
    new_symbol = XsAndOs.place_symbol(PlayGame.input_coords(symbol), symbol) until new_symbol
    new_symbol
  end

  def self.input_coords(symbol)
    player_symbol = symbol.split(' ')[1]
    puts "It's #{player_symbol}'s turn. Enter the coordinates (line, column) for your new #{player_symbol}."
    gets.chomp.split(',')
  end
end
