namespace :test do
  desc "List all characters in the database"
  task list_characters: :environment do
    characters = Character.all
    if characters.any?
      puts "Characters in database:"
      characters.each do |char|
        puts "  - #{char.character_name} (Level #{char.level})"
      end
    else
      puts "No characters found in database"
    end
  end
  
  desc "Test level progression by setting first character to level 50"
  task test_level_progression: :environment do
    character = Character.first
    
    if character
      puts "Testing with character: #{character.character_name}"
      puts "\nBefore update (Level #{character.level}):"
      puts "  HP: #{character.hp}"
      puts "  Base Attack: #{character.base_attack}"
      puts "  Base Defend: #{character.base_defend}"
      puts "  Brain: #{character.brain}"
      puts "  Knowledge: #{character.knowledge}"
      puts "  Coding: #{character.coding}"
      puts "  Algorithm: #{character.algorithm}"
      puts "  Caffeine: #{character.caffeine}"
      puts "  Luck: #{character.luck}"
      
      character.update(level: 50)
      
      puts "\n✅ Updated to level 50"
      puts "\nAfter update:"
      puts "  Level: #{character.level}"
      puts "  HP: #{character.hp}"
      puts "  Base Attack: #{character.base_attack}"
      puts "  Base Defend: #{character.base_defend}"
      puts "  Brain: #{character.brain}"
      puts "  Knowledge: #{character.knowledge}"
      puts "  Coding: #{character.coding}"
      puts "  Algorithm: #{character.algorithm}"
      puts "  Caffeine: #{character.caffeine}"
      puts "  Luck: #{character.luck}"
    else
      puts "No characters found in database"
    end
  end
  
  desc "Test level progression by setting first character to level 99"
  task test_level_99: :environment do
    character = Character.first
    
    if character
      puts "Testing with character: #{character.character_name}"
      puts "\nBefore update (Level #{character.level}):"
      puts "  HP: #{character.hp}"
      puts "  Base Attack: #{character.base_attack}"
      puts "  Base Defend: #{character.base_defend}"
      puts "  Brain: #{character.brain}"
      puts "  Knowledge: #{character.knowledge}"
      puts "  Coding: #{character.coding}"
      puts "  Algorithm: #{character.algorithm}"
      puts "  Caffeine: #{character.caffeine}"
      puts "  Luck: #{character.luck}"
      
      character.update(level: 99)
      
      puts "\n✅ Updated to level 99 (Max Level)"
      puts "\nAfter update:"
      puts "  Level: #{character.level}"
      puts "  HP: #{character.hp}"
      puts "  Base Attack: #{character.base_attack}"
      puts "  Base Defend: #{character.base_defend}"
      puts "  Brain: #{character.brain}"
      puts "  Knowledge: #{character.knowledge}"
      puts "  Coding: #{character.coding}"
      puts "  Algorithm: #{character.algorithm}"
      puts "  Caffeine: #{character.caffeine}"
      puts "  Luck: #{character.luck}"
    else
      puts "No characters found in database"
    end
  end
end
