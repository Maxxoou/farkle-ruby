def roll_dice(number_of_dice)
  faces = [1, 2, 3, 4, 5, 6]
  result = []
  number_of_dice.times do
    result << faces.sample
  end
  result
end
