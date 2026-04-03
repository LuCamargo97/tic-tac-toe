# frozen_string_literal: true

class Game
  attr_reader :board, :current_player

  def initialize
    @board = Board.new
    @current_player = 'X'
  end

  def grid
    @board.instance_variable_get(:@grid)
  end

  def play_turn(row, col)
    return 'invalid' unless @board.place_mark?(row, col, @current_player)

    return 'win' if @board.won?
    return 'draw' if @board.draw?

    switch_player
    'continue'
  end

  private

  def switch_player
    @current_player = (@current_player == 'X' ? 'O' : 'X')
  end
end
