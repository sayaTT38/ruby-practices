# frozen_string_literal: true

require './lib/shot'
require 'minitest/autorun'

class ShotTest < Minitest::Test

  def test_shot_ストライク
    shot = Shot.new('X')
    assert_equal 10, shot.score
  end

  def test_shot_ゼロ
    shot = Shot.new('0')
    assert_equal 0, shot.score
  end

  def test_shot_普通の数字
    shot = Shot.new('5')
    assert_equal 5, shot.score
  end
end
