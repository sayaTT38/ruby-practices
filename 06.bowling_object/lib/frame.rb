# frozen_string_literal: true

require_relative 'shot'

class Frame
  def initialize(first_mark, second_mark = nil, third_mark = nil)
    @first_shot = Shot.new(first_mark)
    @second_shot = Shot.new(second_mark) if second_mark
    @third_shot = Shot.new(third_mark) if third_mark
  end

  def score
    [@first_shot, @second_shot, @third_shot].compact.sum(&:score)
  end

  def spare?
    !@second_shot.nil? && score == 10
  end

  def strike?
    @second_shot.nil? && score == 10
  end

  def first_shot_score
    @first_shot.score
  end

  def second_shot_score
    @second_shot&.score
  end
end
