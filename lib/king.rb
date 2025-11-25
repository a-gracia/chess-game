require_relative 'piece'

class King < Piece
  def initialize(color, file, rank)
    super(:king, color, file, rank)
  end
end
