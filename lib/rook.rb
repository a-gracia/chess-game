require_relative 'piece'

class Rook < Piece
  def initialize(color, file, rank)
    super(:rook, color, file, rank)
    find_neighbors
  end

  def find_neighbors
    neighbors = []

    -8.upto 8 do |df|
      position = [(@file.ord + df).chr, @rank]
      neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

      position = [@file.ord.chr, @rank + df]
      neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)
    end

    neighbors.delete([@file, @rank])
    @neighbors = neighbors
  end
end
