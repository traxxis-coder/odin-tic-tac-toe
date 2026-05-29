# This class governs the placement of Xs and Os on the board
# checks valid placement and victory conditions
class XsAndOs
  VICTORY = [[[1, 1], [1, 2], [1, 3]],
             [[2, 1], [2, 2], [2, 3]],
             [[3, 1], [3, 2], [3, 3]],
             [[1, 1], [2, 1], [3, 1]],
             [[1, 2], [2, 2], [3, 2]],
             [[1, 3], [2, 3], [3, 3]],
             [[1, 1], [2, 2], [3, 3]],
             [[3, 1], [2, 2], [1, 3]]].freeze

  attr_accessor :all_xs, :all_os
  attr_reader :new_symbol, :x, :y

  def initialize
    @all_xs = []
    @all_os = []
  end

  def place_symbol
    if coords_valid?
      new_symbol[:symbol] == '| X |' ? all_xs.push(new_symbol[:coords]) : all_os.push(new_symbol[:coords])
    else
      puts 'Invalid coordinates.'
    end
  end

  def coords_valid?
    x.between?(1, 3) &&
      y.between?(1, 3) &&
      !all_xs.include?(new_symbol[:coords]) &&
      !all_os.include?(new_symbol[:coords])
  end

  def victory?(symbol)
    list = symbol == '| X |' ? all_xs : all_os
    VICTORY.any? do |line|
      line.all? do |item|
        list.include?(item)
      end
    end
  end

  def new_symbol=(new_symbol)
    @new_symbol = new_symbol
    @x = new_symbol[:coords][0]
    @y = new_symbol[:coords][1]
  end
end
