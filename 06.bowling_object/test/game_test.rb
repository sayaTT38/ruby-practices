# frozen_string_literal: true

require './lib/game'
require 'minitest/autorun'

class GameTest < Minitest::Test

  def test_score_ストライクスペアなし
    game = Game.new(['0', '4', '1', '5', '0', '0', '0', '0' ,'4', '2', '4', '3', '2', '5', '1', '8', '1', '0', '4', '2'])
    assert_equal 46, game.score
  end

  def test_score_スペアのボーナス
    game = Game.new(['6', '4', '3', '2', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0'])
    assert_equal 18, game.score
  end

  def test_score_ストライクのボーナス
    game = Game.new(['X', '3', '2', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0'])
    assert_equal 20, game.score
  end

  def test_score_スペアと連続ストライクあり_10フレーム目2投
    game = Game.new(['0', '10', '1', '5', '0', '0', '0', '0' ,'X', 'X', 'X', '5', '1', '8', '1', '0', '4'])
    assert_equal 107, game.score
  end

  def test_score_10フレーム目ストライク
    game = Game.new(['6', '3', '9', '0', '0', '3', '8', '2', '7', '3', 'X', '9', '1', '8', '0', 'X', 'X', 'X', 'X'])
    assert_equal 164, game.score
  end

  def test_score_9フレーム目ストライク
    game = Game.new(['6', '3', '9', '0', '0', '3', '8', '2', '7', '3', 'X', '9', '1', '8', '0', 'X', 'X', '1','8'])
    assert_equal 144, game.score
  end

def test_score_10フレーム目スペア
  game = Game.new(['0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '5', '5', '0'])
  assert_equal 10, game.score
end

  def test_build_frames_10フレーム目ストライクの場合
    game = Game.new(['6', '3', '9', '0', '0', '3', '8', '2', '7', '3', 'X', '9', '1', '8', '0', 'X', 'X', 'X', 'X'])
    assert_equal 10, game.build_frames.length
  end

  def test_build_frames_10フレーム目スペアの場合
    game = Game.new(['6', '3', '9', '0', '0', '3', '8', '2', '7', '3', 'X', '9', '1', '8', '0', 'X', '6', '4', '5'])
    assert_equal 10, game.build_frames.length
  end

  def test_build_frames_10フレーム目2投で終わる場合
    game = Game.new(['6', '3', '9', '0', '0', '3', '8', '2', '7', '3', 'X', '9', '1', '8', '0', 'X', '6', '3'])
    assert_equal 10, game.build_frames.length
  end
end
