# frozen_string_literal: true

require_relative 'frame'

class Game
  NORMAL_FRAME_COUNT = 9

  def initialize(marks)
    @marks = marks
    @frames = build_frames
  end

  def score
    @frames.each_with_index.sum do |frame, index|
      if !last_frame?(index) && (frame.spare? || frame.strike?)
        frame.score + calc_bonus(index)
      else
        frame.score
      end
    end
  end

  private

  def calc_bonus(index)
    next_frame = @frames[index + 1]
    if @frames[index].spare?
      next_frame.first_shot_score
    elsif @frames[index].strike?
      if next_frame.strike?
        next_frame.first_shot_score + @frames[index + 2].first_shot_score
      else
        next_frame.first_shot_score + next_frame.second_shot_score
      end
    end
  end

  def build_frames
    position = 0
    frames = []
    NORMAL_FRAME_COUNT.times do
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

  def last_frame?(index)
    index == @frames.length - 1
  end
end
