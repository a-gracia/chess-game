require_relative 'piece'

class Rook < Piece
  def initialize(color, file, rank)
    super(:rook, color, file, rank)
    calculate_deltas
    find_neighbors
  end

  def calculate_deltas
    -8.upto(8) do |delta|
      next if delta.zero?

      @deltas << [0, delta]
      @deltas << [delta, 0]
    end
  end
end
