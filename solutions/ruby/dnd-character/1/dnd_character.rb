=begin
Write your code for the 'D&D Character' exercise in this file. Make the tests in
`dnd_character_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/dnd-character` directory.
=end

class DndCharacter
  attr_reader :strength, :dexterity, :constitution, :intelligence, :wisdom, :charisma, :hitpoints
  
  BASE_HITPOINTS = 10

  def self.modifier(score)
    (score - 10) / 2
  end

  def initialize
    @strength = ability_score
    @dexterity = ability_score
    @constitution = ability_score
    @intelligence = ability_score
    @wisdom = ability_score
    @charisma = ability_score
    @hitpoints = BASE_HITPOINTS + DndCharacter.modifier(@constitution)
  end

  def ability_score
    rolls = Array.new(4) { rand(1..6) }
    rolls.sum - rolls.min
  end
end
