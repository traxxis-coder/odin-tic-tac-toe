require_relative '../lib/xs_and_os'

describe XsAndOs do
  describe '#coords_valid?' do
    let(:xo_coords) { described_class.new }

    before do
      xo_coords.new_symbol = { coords: [1, 1], symbol: '| X |' }
      xo_coords.place_symbol
      xo_coords.new_symbol = { coords: [2, 3], symbol: '| O |' }
      xo_coords.place_symbol
    end
    context 'when coordinates are valid' do
      it 'returns true' do
        xo_coords.new_symbol = { coords: [2, 1] }
        expect(xo_coords).to be_coords_valid
      end
    end

    context 'when coordinates are outside the board' do
      it 'returns false' do
        xo_coords.new_symbol = { coords: [4, 3] }
        expect(xo_coords).not_to be_coords_valid
      end
    end

    context 'when coordinates already contain a symbol' do
      it 'returns false' do
        xo_coords.new_symbol = { coords: [2, 3] }
        expect(xo_coords).not_to be_coords_valid
      end
    end
  end

  describe '#place_symbol' do
    let(:xo_place) { described_class.new }

    context 'when an X is placed in [1, 2]' do
      before do
        xo_place.new_symbol = { coords: [1, 2], symbol: '| X |' }
        xo_place.place_symbol
      end

      it 'adds the coords to the list of Xs' do
        expect(xo_place.all_xs).to include([1, 2])
      end

      it 'does not add the coords to the list of Os' do
        expect(xo_place.all_os).not_to include([1, 2])
      end

      it 'does not add inverted coords to the list fo Xs' do
        expect(xo_place.all_xs).not_to include([2, 1])
      end
    end
  end
  describe '#victory?' do
    context 'when the top line is three Xs' do
      let(:xo_line) { described_class.new }

      before do
        xo_line.new_symbol = { coords: [1, 1], symbol: '| X |' }
        xo_line.place_symbol
        xo_line.new_symbol = { coords: [1, 2], symbol: '| X |' }
        xo_line.place_symbol
        xo_line.new_symbol = { coords: [1, 3], symbol: '| X |' }
        xo_line.place_symbol
      end

      it 'declares victory for the Xs player' do
        expect(xo_line.victory?('| X |')).to be true
      end

      it 'returns false for the Os player' do
        expect(xo_line.victory?('| O |')).to be false
      end
    end

    context 'when the second line has three Os' do
      subject(:xo_line_two) { described_class.new }

      before do
        xo_line_two.new_symbol = { coords: [2, 1], symbol: '| O |' }
        xo_line_two.place_symbol
        xo_line_two.new_symbol = { coords: [2, 2], symbol: '| O |' }
        xo_line_two.place_symbol
        xo_line_two.new_symbol = { coords: [2, 3], symbol: '| O |' }
        xo_line_two.place_symbol
      end

      it 'declares victory for the Os player' do
        expect(xo_line_two.victory?('| O |')).to be true
      end
    end

    context 'when a diagonal has two Xs and one O' do
      let(:xo_diagonal) { described_class.new }

      before do
        xo_diagonal.new_symbol = { coords: [1, 1], symbol: '| X |' }
        xo_diagonal.place_symbol
        xo_diagonal.new_symbol = { coords: [2, 2], symbol: '| O |' }
        xo_diagonal.place_symbol
        xo_diagonal.new_symbol = { coords: [3, 3], symbol: '| X |' }
        xo_diagonal.place_symbol
      end

      it 'returns false for the Xs player' do
        expect(xo_diagonal.victory?('| X |')).to be false
      end

      it 'returns false for the Os player' do
        expect(xo_diagonal.victory?('| O |')).to be false
      end
    end

    context 'when the first column has three Xs' do
      subject(:xo_column) { described_class.new }

      before do
        xo_column.new_symbol = { coords: [1, 1], symbol: '| X |' }
        xo_column.place_symbol
        xo_column.new_symbol = { coords: [2, 1], symbol: '| X |' }
        xo_column.place_symbol
        xo_column.new_symbol = { coords: [3, 1], symbol: '| X |' }
        xo_column.place_symbol
      end

      it 'declares victory for the Xs player' do
        expect(xo_column.victory?('| X |')).to be true
      end
    end
  end
end
