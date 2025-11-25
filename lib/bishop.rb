require_relative 'piece'

class Bishop < Piece
  def initialize(color, file, rank)
    super(:bishop, color, file, rank)
    @neighbors = find_neighbors
  end

  def find_neighbors
    neighbors = []

    -8.upto 8 do |df|
      position = [(@file.ord + df).chr, @rank + df]
      neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

      position = [(@file.ord + df).chr, @rank - df]
      neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)
    end

    neighbors.delete([@file, @rank])
    neighbors
  end
end
