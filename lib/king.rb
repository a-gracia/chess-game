require_relative 'piece'

class King < Piece
  def initialize(color, file, rank)
    super(:king, color, file, rank)
    calculate_deltas
    find_neighbors
  end

  def calculate_deltas
    @deltas = [[1, 1], [1, 0], [1, -1], [0, 1], [0, -1], [-1, 1], [-1, 0], [-1, -1]]
  end
end
