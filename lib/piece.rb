class Piece
  attr_accessor :file, :rank
  attr_reader :icon, :neighbors, :color, :type

  def initialize(type, color, file, rank)
    @type = type
    @color = color
    @icon = set_icon
    @file = file
    @rank = rank
    @neighbors = []
    @deltas = []
  end

  def set_icon
    case @type
    when :pawn
      @color == :black ? '♙' : '♟'
    when :rook
      @color == :black ? '♖' : '♜'
    when :knight
      @color == :black ? '♘' : '♞'
    when :bishop
      @color == :black ? '♗' : '♝'
    when :king
      @color == :black ? '♔' : '♚'
    when :queen
      @color == :black ? '♕' : '♛'
    end
  end

  def find_neighbors(board)
    @neighbors = []

    valid_deltas = find_valid_deltas(board)

    valid_deltas.each do |df, dr|
      file = (@file.ord + df).chr
      rank = @rank + dr

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      @neighbors << [file, rank]
    end

    @neighbors = @neighbors.sort_by(&:last).sort_by(&:first)
  end

  def find_valid_deltas(board)
    valid_deltas = []

    # valid deltas for knights
    if @type == :knight
      @deltas.each do |delta|
        file = (@file.ord + delta[0]).chr
        rank = @rank + delta[1]
        piece = board.dig(file, rank)

        valid_deltas << delta if piece.nil? || piece.color != @color
      end
    end

    # valid deltas for other pieces
    # right
    1.upto(8) do |df|
      file = (@file.ord + df).chr
      rank = @rank

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [df, 0]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [df, 0]
        break
      end
    end

    # left
    1.upto(8) do |df|
      file = (@file.ord - df).chr
      rank = @rank

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [-df, 0]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [-df, 0]
        break
      end
    end

    # up
    1.upto(8) do |dr|
      file = @file
      rank = @rank + dr

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [0, dr]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [0, dr]
        break
      end
    end

    # down
    1.upto(8) do |dr|
      file = @file
      rank = @rank - dr

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [0, -dr]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [0, -dr]
        break
      end
    end
    # upright
    1.upto(8) do |delta|
      file = (@file.ord + delta).chr
      rank = @rank + delta

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [delta, delta]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [delta, delta]
        break
      end
    end

    # downright
    1.upto(8) do |delta|
      file = (@file.ord + delta).chr
      rank = @rank - delta

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [delta, -delta]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [delta, -delta]
        break
      end
    end

    # downleft
    1.upto(8) do |delta|
      file = (@file.ord - delta).chr
      rank = @rank - delta

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [-delta, -delta]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [-delta, -delta]
        break
      end
    end

    # upleft
    1.upto(8) do |delta|
      file = (@file.ord - delta).chr
      rank = @rank + delta

      piece = board.dig(file, rank)

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      if piece.nil?
        valid_deltas << [-delta, delta]
      elsif piece.color == @color
        break
      elsif piece.color != @color
        valid_deltas << [-delta, delta]
        break
      end
    end

    # require 'pry-byebug'
    # binding.pry
    valid_deltas.intersection(@deltas)
  end
end
