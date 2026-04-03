# frozen_string_literal: true

class Board
  COLUMN_MAP = { 'A' => 0, 'B' => 1, 'C' => 2 }.freeze

  def initialize
    @grid = Array.new(3) { Array.new(3, ' ') }
  end

  def display
    puts '   A   B   C'
    @grid.each_with_index do |row, index|
      puts "#{index + 1}  #{row[0]} | #{row[1]} | #{row[2]}"
      puts '  ---+---+---' unless index == 2
    end
    nil
  end

  def place_mark?(row, col, marker)
    return false unless valid_move?(row, col)

    @grid[row][col] = marker
    true
  end

  def won?
    row_win? || column_win? || diagonal_win?
  end

  def draw?
    row_dead? && column_dead? && diagonal_dead?
  end

  private

  def valid_move?(row, col)
    return false unless row&.between?(0, 2) && col&.between?(0, 2)

    @grid[row][col] == ' '
  end

  def row_win?
    @grid.any? { |row| row.uniq.one? && row.first != ' ' }
  end

  def row_dead?
    @grid.all? { |row| row.include?('X') && row.include?('O') }
  end

  def column_win?
    (0..2).any? do |col_index|
      column_items = @grid.map { |row| row[col_index] }

      column_items.uniq.one? && column_items.first != ' '
    end
  end

  def column_dead?
    (0..2).all? do |col_index|
      column_items = @grid.map { |row| row[col_index] }

      column_items.include?('X') && column_items.include?('O')
    end
  end

  def diagonal_win?
    diagonals = [
      (0..2).map { |index| @grid[index][index] },
      (0..2).map { |index| @grid[index][2 - index] }
    ]

    diagonals.any? do |diagonal_items|
      diagonal_items.uniq.one? && diagonal_items.first != ' '
    end
  end

  def diagonal_dead?
    diagonals = [
      (0..2).map { |i| @grid[i][i] },
      (0..2).map { |i| @grid[i][2 - i] }
    ]

    diagonals.all? { |diag| diag.include?('X') && diag.include?('O') }
  end
end
