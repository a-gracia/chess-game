require 'json'
require_relative 'pawn'
require_relative 'rook'
require_relative 'bishop'
require_relative 'knight'
require_relative 'queen'
require_relative 'king'

class Board
  def initialize
    @board = create_board
    @current_player = :white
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
    'a'.upto('h') { |file| @board[file][2] = Pawn.new(:white, file, 2) }

    @board['a'][1] = Rook.new(:white, 'a', 1)
    @board['b'][1] = Knight.new(:white, 'b', 1)
    @board['c'][1] = Bishop.new(:white, 'c', 1)
    @board['d'][1] = Queen.new(:white, 'd', 1)
    @board['e'][1] = King.new(:white, 'e', 1)
    @board['f'][1] = Bishop.new(:white, 'f', 1)
    @board['g'][1] = Knight.new(:white, 'g', 1)
    @board['h'][1] = Rook.new(:white, 'h', 1)

    # Black pieces
    'a'.upto('h') { |file| @board[file][7] = Pawn.new(:black, file, 7) }

    @board['a'][8] = Rook.new(:black, 'a', 8)
    @board['b'][8] = Knight.new(:black, 'b', 8)
    @board['c'][8] = Bishop.new(:black, 'c', 8)
    @board['d'][8] = Queen.new(:black, 'd', 8)
    @board['e'][8] = King.new(:black, 'e', 8)
    @board['f'][8] = Bishop.new(:black, 'f', 8)
    @board['g'][8] = Knight.new(:black, 'g', 8)
    @board['h'][8] = Rook.new(:black, 'h', 8)
  end

  def start_game
    puts 'Welcome to chess!'
    loop do
      puts 'Choose an option:'
      puts '1. New game'
      puts '2. Load game'
      choice = gets.chomp.to_i

      load_game if choice == 2
      break if choice.between?(1, 2)
    end

    loop do
      display_board

      next unless ask_user_input == 'save'

      puts 'Saving game...'
      save_game
      puts 'Game saved'
      break
    end
  end

  def display_board
    puts '  +---+---+---+---+---+---+---+---+'
    8.downto(1) do |rank|
      a = @board.dig('a', rank).nil? ? ' ' : @board.dig('a', rank).icon
      b = @board.dig('b', rank).nil? ? ' ' : @board.dig('b', rank).icon
      c = @board.dig('c', rank).nil? ? ' ' : @board.dig('c', rank).icon
      d = @board.dig('d', rank).nil? ? ' ' : @board.dig('d', rank).icon
      e = @board.dig('e', rank).nil? ? ' ' : @board.dig('e', rank).icon
      f = @board.dig('f', rank).nil? ? ' ' : @board.dig('f', rank).icon
      g = @board.dig('g', rank).nil? ? ' ' : @board.dig('g', rank).icon
      h = @board.dig('h', rank).nil? ? ' ' : @board.dig('h', rank).icon

      puts "#{rank} | #{a} | #{b} | #{c} | #{d} | #{e} | #{f} | #{g} | #{h} |"
      puts '  +---+---+---+---+---+---+---+---+'
    end
    puts '    a   b   c   d   e   f   g   h  '
  end

  def ask_user_input
    origin = nil
    selected_piece = nil
    loop do
      puts "Current player: #{@current_player.capitalize}s"
      puts 'Enter S to save the game'
      puts 'Choose the piece you want to move. i.e. f2'
      origin = gets.chomp.downcase
      selected_piece = @board.dig(origin[0], origin[1].to_i)

      break if !selected_piece.nil? && selected_piece.color == @current_player
      return 'save' if origin.downcase == 's'
    end

    selected_piece.find_neighbors(@board)

    destiny = nil

    loop do
      puts "You chose #{selected_piece.icon}"
      puts 'Where do you want to move this piece?'
      options = selected_piece.neighbors.reduce('') { |result, item| result + item.join + ', ' }
      puts "Available options: #{options}"

      destiny = gets.chomp.downcase
      break if selected_piece.neighbors.include?([destiny[0], destiny[1].to_i])
    end

    update_position([origin[0], origin[1].to_i], [destiny[0], destiny[1].to_i])

    switch_player
  end

  def update_position(origin, destiny)
    selected_piece = @board.dig(origin[0], origin[1].to_i)
    selected_piece.file = destiny[0]
    selected_piece.rank = destiny[1].to_i

    @board[origin[0]][origin[1].to_i] = nil
    @board[destiny[0]][destiny[1].to_i] = selected_piece
  end

  def switch_player
    @current_player = @current_player == :white ? :black : :white
  end

  def save_game
    f = File.new 'saved_game', 'w'
    board_data = []

    @board.each_value do |file|
      file.each_value do |piece|
        next if piece.nil?

        piece_data = {
          file: piece.file,
          rank: piece.rank,
          type: piece.type,
          color: piece.color
        }
        board_data << piece_data
      end
    end
    data_hash = {
      board: board_data,
      current_player: @current_player
    }

    json_data = JSON.dump(data_hash)

    f.write(json_data)
    f.close
  end

  def load_game
    f = File.read 'saved_game'
    json_data = JSON.parse f

    @current_player = json_data['current_player']

    @board = create_board
    board_data = json_data['board']
    require 'pry-byebug'
    board_data.each do |piece|
      next if piece.nil?

      piece_object = nil

      # binding.pry
      file = piece['file']
      rank = piece['rank']
      color = piece['color'].to_sym

      case piece['type'].to_sym
      when :pawn
        piece_object = Pawn.new(color, file, rank)
      when :rook
        piece_object = Rook.new(color, file, rank)
      when :bishop
        piece_object = Bishop.new(color, file, rank)
      when :knight
        piece_object = Knight.new(color, file, rank)
      when :queen
        piece_object = Queen.new(color, file, rank)
      when :king
        piece_object = King.new(color, file, rank)
      end
      @board[file][rank] = piece_object
    end
  end
end
