class Piece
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
      @color == :white ? '♙' : '♟'
    when :rook
      @color == :white ? '♖' : '♜'
    when :knight
      @color == :white ? '♘' : '♞'
    when :bishop
      @color == :white ? '♗' : '♝'
    when :king
      @color == :white ? '♔' : '♚'
    when :queen
      @color == :white ? '♕' : '♛'
    end
  end
end
