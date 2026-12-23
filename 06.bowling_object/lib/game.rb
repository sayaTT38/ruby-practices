# frozen_string_literal: true

require_relative 'frame'

class Game
  def initialize(marks)
    @marks = marks
    @frames = build_frames
  end

  def score
    # @frames.sum(&:score)
    @frames.each_with_index.sum do |frame, index|
      if !last_frame?(index) && (frame.spare? || frame.strike?)
        frame.score + calc_bonus(index)
      else
        frame.score
      end
    end
  end

  def calc_bonus(index)
    if @frames[index].spare?
      @frames[index + 1].first_shot_score
    elsif @frames[index].strike?
      if @frames[index + 1].strike?
        @frames[index + 1].first_shot_score +  @frames[index + 2].first_shot_score
      else
        @frames[index + 1].first_shot_score + @frames[index + 1].second_shot_score
      end
    else
      0
    end
  end

  def build_frames
    position = 0
    frames = []
    9.times do
      if @marks[position] == 'X'
        frames << Frame.new(@marks[position])
        position += 1
      else
        frames << Frame.new(@marks[position], @marks[position + 1])
        position += 2
      end
    end
    # 10フレーム目 ※10フレーム目だけ、配列の長さが3以上の可能性がある
    frames << Frame.new(*@marks[position..])
  end

  private

  def last_frame?(index)
    index == 9
  end
end
