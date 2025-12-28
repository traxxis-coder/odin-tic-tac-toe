require_relative 'lib/play_game'

game = PlayGame.new_game
loop do
  loop do
    new_symbol = PlayGame.play_round('| X |')
    game.update_board(new_symbol)
    if XsAndOs.victory?('| X |')
      puts 'Player X wins! Congratulations!'
      break
    elsif game.full_board?
      puts 'This game is a draw!'
      break
    end
    new_symbol = PlayGame.play_round('| O |')
    game.update_board(new_symbol)
    if XsAndOs.victory?('| O |')
      puts 'Player O wins! Congratulations!'
      break
    elsif game.full_board?
      puts 'This game is a draw!'
      break
    end
  end
  puts 'Would you like to play again? y/n'
  answer = gets.chomp.downcase
  break unless answer == 'y'

  game.clear_board
end
# new_symbol = PlayGame.play_round('| X |')
# game.update_board(new_symbol)
# new_symbol = PlayGame.play_round('| X |')
# game.update_board(new_symbol)
# new_symbol = PlayGame.play_round('| X |')
# game.update_board(new_symbol)
# puts "Victory: #{XsAndOs.victory?('| X |')}"
