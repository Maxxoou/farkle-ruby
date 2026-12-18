require "minitest/autorun"
require_relative "../lib/scoring"

class ScoringTest < Minitest::Test
  def test_single_one_scores_100
    assert_equal 100, score_dice([1])
  end

  def test_single_five_scores_50
    assert_equal 50, score_dice([5])
  end

  def test_single_two_scores_0
    assert_equal 0, score_dice([2])
  end

  def test_one_and_five_scores_150
    assert_equal 150, score_dice([1, 5])
  end

  def test_three_of_one_scores_1000
    assert_equal 1000, score_dice([1, 1, 1])
  end

  def test_four_of_one_scores_2000
    assert_equal 2000, score_dice([1, 1, 1, 1])
  end

  def test_three_of_two_scores_200
    assert_equal 200, score_dice([2, 2, 2])
  end

  def test_four_of_two_scores_400
    assert_equal 400, score_dice([2, 2, 2, 2])
  end

  def test_three_of_five_scores_500
    assert_equal 500, score_dice([5, 5, 5])
  end

  def test_three_of_one_and_five_scores_1500
    assert_equal 1500, score_dice([1, 1, 1, 5, 5, 5])
  end

  def test_straight_from_one_to_five_scores_500
    assert_equal 500, score_dice([1, 2, 3, 4, 5])
  end

  def test_straight_from_two_to_six_scores_750
    assert_equal 750, score_dice([2, 3, 4, 5, 6])
  end

  def test_straight_from_one_to_six_scores_1500
    assert_equal 1500, score_dice([1, 2, 3, 4, 5, 6])
  end

  def test_straight_from_one_to_five_plus_five_scores_550
    assert_equal 550, score_dice([1, 2, 3, 4, 5, 5])
  end

  def test_consume_straight_removes_used_dice
    counts = count_faces([1, 2, 3, 4, 5, 5])

    consume_straight!(counts, 1, 5)

    assert_equal 0, counts[1]
    assert_equal 0, counts[2]
    assert_equal 0, counts[3]
    assert_equal 0, counts[4]
    assert_equal 1, counts[5]
  end
  def test_single_one_is_valid_selection
    assert valid_scoring_selection?([1])
  end
  def test_single_five_is_valid_selection
    assert valid_scoring_selection?([5])
  end
  def test_single_two_is_not_valid_selection
    refute valid_scoring_selection?([2])
  end

  def test_one_and_two_is_not_valid_selection
    refute valid_scoring_selection?([1, 2])
  end

  def test_three_of_two_is_valid_selection
    assert valid_scoring_selection?([2, 2, 2])
  end

  def test_straight_from_one_to_five_is_valid_selection
    assert valid_scoring_selection?([1, 2, 3, 4, 5])
  end

  def test_roll_without_scoring_dice_is_farkle
    assert farkle?([2, 2, 3, 3, 4, 6])
  end

  def test_roll_with_single_one_is_not_farkle
    refute farkle?([1, 2, 3, 4, 6, 6])
  end

  def test_roll_with_single_five_is_not_farkle
    refute farkle?([2, 3, 4, 5, 6, 6])
  end

  def test_roll_with_three_of_a_kind_is_not_farkle
    refute farkle?([2, 2, 2, 3, 4, 6])
  end

  def test_empty_roll_is_a_valid_selection
    refute valid_scoring_selection?([])
  end

  def test_three_twos_plus_non_scoring_four_scores_200
    assert_equal 200, score_dice([2, 2, 2, 4])
  end

  def test_three_twos_plus_non_scoring_four_in_invalid
    refute valid_scoring_selection?([2, 2, 2, 4])
  end

  def test_five_two_scores_800
    assert_equal 800, score_dice([2, 2, 2, 2, 2])
  end

  def test_six_two_scores_1600
    assert_equal 1600, score_dice([2, 2, 2, 2, 2, 2])
  end

  def test_five_one_scores_4000
    assert_equal 4000, score_dice([1, 1, 1, 1, 1])
  end

  def test_six_one_scores_8000
    assert_equal 8000, score_dice([1, 1, 1, 1, 1, 1])
  end

  def test_three_of_three_plus_one_plus_five_scores_450
    assert_equal 450, score_dice([3, 3, 3, 1, 5])
  end

  def test_three_of_three_plus_one_plus_five_is_valid
    assert valid_scoring_selection?([3, 3, 3, 1, 5])
  end
end
