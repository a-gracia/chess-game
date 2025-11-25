require_relative 'piece'

class Knight < Piece
  def initialize(color, file, rank)
    super(:knight, color, file, rank)
  end
end
