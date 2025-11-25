require_relative 'piece'

class Bishop < Piece
  def initialize(color, file, rank)
    super(:bishop, color, file, rank)
    calculate_deltas
    find_neighbors
  end

  def calculate_deltas
    -8.upto(8) do |delta|
      next if delta.zero?

      @deltas << [delta, delta]
      @deltas << [delta, -delta]
    end
  end
end
