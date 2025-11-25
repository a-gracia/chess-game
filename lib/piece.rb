class Piece
  attr_accessor :file, :rank
  attr_reader :icon, :neighbors

  def initialize(type, color, file, rank)
    @type = type
    @color = color
    @icon = set_icon
    @file = file
    @rank = rank
    @neighbors = []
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
end
