def count_faces(dice)
  counts = {1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0}

  dice.each do |face|
    counts[face] += 1
  end
  counts
end

def score_of_a_kind(face, quantity)
  if face == 1
    base_score = 1000
  else
    base_score = face * 100
  end

  puissance = quantity - 3

  base_score * 2**puissance
end

def straight?(counts, start_face, end_face)
  (start_face..end_face).all? do |face|
    counts[face] >= 1
  end
end

def consume_straight!(counts, start_face, end_face)
  (start_face..end_face).each do |face|
    counts[face] -= 1
  end
end

def analyse_dice(dice)
  score = 0
  counts = count_faces(dice)

  if straight?(counts, 1, 6)
    consume_straight!(counts, 1, 6)
    score += 1500
  elsif straight?(counts, 2, 6)
    consume_straight!(counts, 2, 6)
    score += 750
  elsif straight?(counts, 1, 5)
    consume_straight!(counts, 1, 5)
    score += 500
  end

  counts.each do |face, quantity|
    if quantity >= 3
      score += score_of_a_kind(face, quantity)
      counts[face] = 0
    elsif face == 1
      score += 100 * quantity
      counts[face] = 0
    elsif face == 5
      score += 50 * quantity
      counts[face] = 0
    end
  end

  [score, counts]
end

def valid_scoring_selection?(dice)
  return false if dice.empty?
  _, counts = analyse_dice(dice)

  counts.all? do |_, quantity|
    quantity == 0
  end
end

def farkle?(dice)
  score, _ = analyse_dice(dice)
  score == 0
end

def score_dice(dice)
  score, _ = analyse_dice(dice)
  score
end
