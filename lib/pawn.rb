require_relative 'piece'

class Pawn < Piece
  def initialize(color, file, rank)
    super(:pawn, color, file, rank)
    calculate_deltas
    find_neighbors
  end

  def calculate_deltas
    @deltas = [
      [-1, @color == :white ? 1 : -1],
      [0, @color == :white ? 1 : -1],
      [1, @color == :white ? 1 : -1]
    ]
    if @color == :white && @rank == 2
      @deltas << [0, 2]
    elsif @color == :black && @rank == 7
      @deltas << [0, -2]
    end
  end
end
