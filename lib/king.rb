require_relative 'piece'

class King < Piece
  def initialize(color, file, rank)
    super(:king, color, file, rank)
    @neighbors = find_neighbors
  end

  def find_neighbors
    neighbors = []

    position = [(@file.ord + 1).chr, @rank + 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord + 1).chr, @rank + 0]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord + 1).chr, @rank - 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord + 0).chr, @rank + 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord + 0).chr, @rank - 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord - 1).chr, @rank + 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord - 1).chr, @rank + 0]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    position = [(@file.ord - 1).chr, @rank - 1]
    neighbors << position if position.first.between?('a', 'h') && position.last.between?(1, 8)

    neighbors
  end
end
