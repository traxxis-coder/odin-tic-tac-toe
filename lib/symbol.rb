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

  @@all_xs = []
  @@all_os = []

  attr_accessor :x, :y, :symbol

  def initialize(x, y, symbol)
    @x = x
    @y = y
    @symbol = symbol
    if symbol == '| X |'
      @@all_xs.push([x, y])
    else
      @@all_os.push([x, y])
    end
  end

  def self.place_symbol(coordinates, symbol)
    x = coordinates[0].to_i
    y = coordinates[1].to_i
    if XsAndOs.coords_valid?(x, y)
      XsAndOs.new(x, y, symbol)
    else
      puts 'Invalid coordinates.'
    end
  end

  def self.coords_valid?(x, y)
    if (1..3).include?(x) && (1..3).include?(y) && !@@all_os.include?([x, y]) && !@@all_xs.include?([x, y])
      true
    else
      false
    end
  end

  def self.victory?(symbol)
    puts "all_os => #{@@all_os}"
    puts "all_os => #{@@all_os}"
    VICTORY.reduce(true) do |victory, conditon|
      conditon.reduce(victory) do |_, cond|
        return false unless symbol == '| X |' ? @@all_xs.include?(cond) : @@all_os.include?(cond)
      end
    end
  end

  def to_s
    "[#{x}, #{y}] => #{symbol}"
  end
end
