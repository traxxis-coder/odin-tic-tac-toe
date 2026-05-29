require_relative '../lib/play_game'

describe PlayGame do
  describe '#play_again?' do
    subject(:game_replay) { described_class.new }
    context 'when input is "y"' do
      before do
        allow(game_replay).to receive(:puts)
        allow(game_replay).to receive(:gets).and_return('y')
      end
      it 'returns true' do
        expect(game_replay).to be_play_again
      end
    end

    context 'when the input is "n"' do
      before do
        allow(game_replay).to receive(:puts)
        allow(game_replay).to receive(:gets).and_return('n')
      end
      it 'returns false' do
        expect(game_replay).not_to be_play_again
      end
    end

    context 'when the input is invalid' do
      before do
        allow(game_replay).to receive(:puts)
        allow(game_replay).to receive(:gets).and_return('not', 'valid', 'input', 'y')
      end
      it 'keeps looping until valid input is entered' do
        expect(game_replay).to receive(:puts).and_return('Invalid input.').exactly(3).times
        expect(game_replay).to receive(:puts).and_return('Would you like to play again? (y/n)').exactly(4).times
        game_replay.play_again?
      end
    end
  end
end
