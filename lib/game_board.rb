# This class manages the game board as a whole and displays it to the players
class GameBoard
  attr_reader :board, :symbols_total, :xo

  def initialize
    @board = [[['| 0 |'], ['| 1 |'], ['| 2 |'], ['| 3 |']],
              [['| 1 |'], ['|   |'], ['|   |'], ['|   |']],
              [['| 2 |'], ['|   |'], ['|   |'], ['|   |']],
              [['| 3 |'], ['|   |'], ['|   |'], ['|   |']]]
    @symbols_total = 0
    @xo = XsAndOs.new
  end

  def update_board
    board[xo.x][xo.y] = xo.new_symbol[:symbol]
    @symbols_total += 1
    display_board
  end

  def full_board?
    @symbols_total >= 9
  end

  def display_board
    4.times do |index|
      puts [@board[index][0], @board[index][1], @board[index][2], @board[index][3]].join('')
    end
  end
end
