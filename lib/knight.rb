require_relative 'piece'

class Knight < Piece
  def initialize(color, file, rank)
    super(:knight, color, file, rank)
    find_neighbors
  end

  def find_neighbors
    neighbors = []
    neighbors << [(@file.ord + 1).chr, @rank + 2] if (@file.ord + 1).chr.between?('a',
                                                                                  'h') && (@rank + 2).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord + 2).chr, @rank + 1] if (@file.ord + 2).chr.between?('a',
                                                                                  'h') && (@rank + 1).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord + 2).chr, @rank - 1] if (@file.ord + 2).chr.between?('a',
                                                                                  'h') && (@rank - 1).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord + 1).chr, @rank - 2] if (@file.ord + 1).chr.between?('a',
                                                                                  'h') && (@rank - 2).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord - 1).chr, @rank - 2] if (@file.ord - 1).chr.between?('a',
                                                                                  'h') && (@rank - 2).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord - 2).chr, @rank - 1] if (@file.ord - 2).chr.between?('a',
                                                                                  'h') && (@rank - 1).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord - 2).chr, @rank + 1] if (@file.ord - 2).chr.between?('a',
                                                                                  'h') && (@rank + 1).between?(1,
                                                                                                               8)
    neighbors << [(@file.ord - 1).chr, @rank + 2] if (@file.ord - 1).chr.between?('a',
                                                                                  'h') && (@rank + 2).between?(1,
                                                                                                               8)

    @neighbors = neighbors
  end
end
