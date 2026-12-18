require_relative "scoring"

def display_roll(roll)
  roll.each_with_index do |dice, index|
    p "#{index + 1}: [#{dice}]"
  end
end

def valid_indices?(chosen_dice_indices, roll)
  !chosen_dice_indices.empty? &&
  chosen_dice_indices.size == chosen_dice_indices.uniq.size &&
  chosen_dice_indices.all? do |index|
    (1..roll.size).include?(index)
  end
end

def choose_dice(roll)
  loop do
    chosen_dice_indices = gets.chomp.delete(" ").chars.map { |choosen_dice| choosen_dice.to_i }

    unless valid_indices?(chosen_dice_indices, roll)
      p "Invalid, choose again"
      next
    end
    selected_dice = []

    chosen_dice_indices.each do |index|
      selected_dice << roll[index - 1]
    end
    if valid_scoring_selection?(selected_dice)
      selected_dice_score = score_dice(selected_dice)
      return [selected_dice, selected_dice_score]
    else
      p "Invalid, choose again"
    end
  end
end
