require_relative 'piece'

class Rook < Piece
  def initialize(color, file, rank)
    super(:rook, color, file, rank)
  end
end
