require_relative "dice"
require_relative "scoring"
require_relative "terminal"

def play_turn
  turn_score = 0
  number_of_dice = 6
  second_answer = "continue"

  while second_answer.downcase != "score"
    roll = roll_dice(number_of_dice)

    if farkle?(roll)
      p roll
      p "Farkle! you lose this turn"
      turn_score = 0
      break
    end

    p "Choose dices to keep"
    display_roll(roll)
    selected_dice, selected_dice_score = choose_dice(roll)
    number_of_dice -= selected_dice.count
    number_of_dice = 6 if number_of_dice == 0

    turn_score += selected_dice_score

    p "Your score is #{turn_score}. Remaining dice: #{number_of_dice}"
    p "Do you want to score or continue?"
    second_answer = gets.chomp

  end
  turn_score
end

def play_game
  target_score = 3000
  player_one_score = 0
  player_two_score = 0

  while player_one_score < target_score && player_two_score < target_score
    p "Player 1 turn"
    player_one_score += play_turn
    p player_one_score
    if player_one_score >= target_score
      p "Player 1 win with #{player_one_score} points"
      break
    else
      p "Player 2 turn"
      player_two_score += play_turn
      p player_two_score
      if player_two_score >= target_score
        p "Player 2 win with #{player_two_score} points"
        break
      end
    end
  end
end
