class Board
  def initialize
    @board = create_board
    initialize_pieces
  end

  # Create a hash with the board
  def create_board
    board = {}
    'a'.upto('h') do |file|
      board[file] = {}
      1.upto 8 do |rank|
        board[file][rank] = nil
      end
    end
    board
  end

  def initialize_pieces
    # White pieces
    'a'.upto('h') do |file|
      @board[file][2] = 'white pawn'
    end

    @board['a'][1] = 'white rook'
    @board['b'][1] = 'white knight'
    @board['c'][1] = 'white bishop'
    @board['d'][1] = 'white queen'
    @board['e'][1] = 'white king'
    @board['f'][1] = 'white bishop'
    @board['g'][1] = 'white knight'
    @board['h'][1] = 'white rook'

    # Black pieces
    'a'.upto('h') do |file|
      @board[file][7] = 'black pawn'
    end
    @board['a'][8] = 'black rook'
    @board['b'][8] = 'black knight'
    @board['c'][8] = 'black bishop'
    @board['d'][8] = 'black queen'
    @board['e'][8] = 'black king'
    @board['f'][8] = 'black bishop'
    @board['g'][8] = 'black knight'
    @board['h'][1] = 'black rook'
  end
end
