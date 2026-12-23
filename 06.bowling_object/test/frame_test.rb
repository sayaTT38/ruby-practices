# frozen_string_literal: true

require './lib/frame'
require 'minitest/autorun'

class FrameTest < Minitest::Test
  def test_score_1から9フレーム目のストライク
    frame = Frame.new('X')
    assert_equal 10, frame.score
  end

  def test_score_通常の点数を2投
    frame = Frame.new('6','3')
    assert_equal 9, frame.score
  end

  def test_score_スペア
    frame = Frame.new('6','4')
    assert_equal 10, frame.score
  end

  def test_score_10フレーム目ストライク
    frame = Frame.new('X','X','X')
    assert_equal 30, frame.score
  end

  def test_score_10フレーム目スペア
    frame = Frame.new('5','5','2')
    assert_equal 12, frame.score
  end

  def test_spare_スペア
    frame = Frame.new('6', '4')
    assert_equal true, frame.spare?
  end

  def test_spare_スペアでもストライクでもない
    frame = Frame.new('6', '3')
    assert_equal false, frame.spare?
  end

  def test_spare_ストライク
    frame = Frame.new('X')
    assert_equal false, frame.spare?
  end

  def test_strike_ストライク
    frame = Frame.new('X')
    assert_equal true, frame.strike?
  end

  def test_strike_ストライクでもスペアでもない
    frame = Frame.new('6', '3')
    assert_equal false, frame.strike?
  end

  def test_strike_スペア
    frame = Frame.new('6', '4')
    assert_equal false, frame.strike?
  end

  def test_first_shot_score_ストライク
    frame = Frame.new('X')
    assert_equal 10, frame.first_shot_score
  end

  def test_first_shot_score_ストライクでもスペアでもない
    frame = Frame.new('6', '3')
    assert_equal 6, frame.first_shot_score
  end

  def test_first_shot_score_スペア
    frame = Frame.new('6', '4')
    assert_equal 6, frame.first_shot_score
  end

  def test_second_shot_score_ストライク
    frame = Frame.new('X')
    assert_nil frame.second_shot_score
  end

  def test_second_shot_score_ストライクでもスペアでもない
    frame = Frame.new('6', '3')
    assert_equal 3, frame.second_shot_score
  end

  def test_second_shot_score_スペア
    frame = Frame.new('6', '4')
    assert_equal 4, frame.second_shot_score
  end
end
