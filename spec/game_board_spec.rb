require_relative '../lib/game_board'
require_relative '../lib/xs_and_os'

describe GameBoard do
  describe '#update_board' do
    context 'when a new X is added to the board' do
      subject(:board_one_x) { described_class.new }

      before do
        allow(board_one_x).to receive(:display_board)
        board_one_x.xo.new_symbol = { coords: [1, 2], symbol: '| X |' }
      end

      it 'contains an X at the correct coordinates' do
        board_one_x.update_board
        expect(board_one_x.board[1][2]).to eq '| X |'
      end

      it 'increments symbols_total by 1' do
        expect { board_one_x.update_board }.to change { board_one_x.symbols_total }.by(1)
      end
    end
  end

  describe '#full_board?' do
    context 'when board is empty' do
      subject(:board_empty) { described_class.new }
      it 'returns false' do
        expect(board_empty).not_to be_full_board
      end
    end

    context 'when board is full' do
      subject(:board_full) { described_class.new }
      before do
        allow(board_full).to receive(:display_board)
        array = [1, 2, 3]
        array_of_coords = array.repeated_permutation(2).to_a
        array_of_coords.each do |coords|
          board_full.xo.new_symbol = { coords: coords, symbol: '| O |' }
          board_full.update_board
        end
      end
      it 'returns true' do
        expect(board_full).to be_full_board
      end
    end
  end
end
