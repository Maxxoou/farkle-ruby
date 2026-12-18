require_relative "game"

p "Do you wanna play?"

answer = gets.chomp

play_game if answer.downcase == "yes"
