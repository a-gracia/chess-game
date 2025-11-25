require_relative 'piece'

class Bishop < Piece
  def initialize(color, file, rank)
    super(:bishop, color, file, rank)
  end
end
