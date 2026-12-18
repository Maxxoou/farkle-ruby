require "minitest/autorun"
require_relative "../lib/terminal"

class TerminalTest < Minitest::Test
  def setup
    @roll = [3, 1, 5, 2]
  end

  def test_valid_indices_accepts_existing_indices_one_two
    assert valid_indices?([1, 2], @roll)
  end

  def test_valid_indices_accepts_existing_indices_one_four
    assert valid_indices?([1, 4], @roll)
  end

  def test_valid_indices_reject_unexisting_indices_five
    refute valid_indices?([5], @roll)
  end

  def test_valid_indices_reject_unexisting_indices_zero
    refute valid_indices?([0], @roll)
  end

  def test_valid_indices_reject_double_indices
    refute valid_indices?([1, 1], @roll)
  end

  def test_valid_indices_reject_empty_indices
    refute valid_indices?([], @roll)
  end
end
