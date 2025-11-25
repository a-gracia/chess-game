require_relative 'piece'

class Queen < Piece
  def initialize(color, file, rank)
    super(:queen, color, file, rank)
  end
end
