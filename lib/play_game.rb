require_relative 'game_board'
require_relative 'xs_and_os'

# This module contains methods needed to run a game of tic-tac-toe
class PlayGame
  attr_reader :board
  attr_accessor :player

  def initialize
    @board = GameBoard.new
    @player = '| O |'
  end

  def play_game
    @player = '| O |'
    loop do
      @player = player == '| O |' ? '| X |' : '| O |'
      play_round
      if game_over?
        puts end_game_message
        break
      end
    end
  end

  def play_round
    loop do
      board.xo.new_symbol = { coords: input_coords(player), symbol: player }
      break if board.xo.coords_valid?

      puts 'Invalid coordinates.'
    end
    board.xo.place_symbol
    board.update_board
  end

  def input_coords(symbol)
    player_symbol = symbol.split(' ')[1]
    puts "It's #{player_symbol}'s turn. Enter the coordinates (line, column) for your new #{player_symbol}."
    gets.chomp.split(',').map(&:to_i)
  end

  def game_over?
    if board.xo.victory?(player)
      @winner = player
      true
    elsif board.full_board?
      @winner = 'tie'
      true
    else
      false
    end
  end

  def end_game_message
    @winner == 'tie' ? 'The game is a tie!' : "Player #{player[2]} wins! Congratulations!"
  end

  def play_again?
    loop do
      puts 'Would you like to play again? (y/n)'
      input = gets.chomp.downcase
      if input == 'y'
        return true
      elsif input == 'n'
        return false
      else
        puts 'Invalid input.'
      end
    end
  end
end
