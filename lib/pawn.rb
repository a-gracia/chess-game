require_relative 'piece'

class Pawn < Piece
  def initialize(color, file, rank)
    super(:pawn, color, file, rank)
  end
end
