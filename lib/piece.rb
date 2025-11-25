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

  def find_neighbors
    @neighbors = []

    @deltas.each do |df, dr|
      file = (@file.ord + df).chr
      rank = @rank + dr

      next unless file.between?('a', 'h') && rank.between?(1, 8)

      @neighbors << [file, rank]
    end

    @neighbors = @neighbors.sort_by(&:last).sort_by(&:first)
  end

  def find_valid_deltas
  end
end
