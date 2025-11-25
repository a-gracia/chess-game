require_relative 'piece'

class Queen < Piece
  def initialize(color, file, rank)
    super(:queen, color, file, rank)

    calculate_deltas
    find_neighbors
  end

  def calculate_deltas
    -8.upto(8) do |delta|
      next if delta.zero?

      @deltas << [delta, delta]
      @deltas << [delta, -delta]
      @deltas << [0, delta]
      @deltas << [delta, 0]
    end
  end
end
