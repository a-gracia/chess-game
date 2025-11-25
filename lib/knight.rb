require_relative 'piece'

class Knight < Piece
  def initialize(color, file, rank)
    super(:knight, color, file, rank)
    calculate_deltas
  end

  def calculate_deltas
    @deltas = [[-2, 1], [-1, 2], [1, 2], [2, 1], [2, -1], [1, -2], [-1, -2],
               [-2, -1]]
  end
end
