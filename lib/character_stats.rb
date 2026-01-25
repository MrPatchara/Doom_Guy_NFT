require 'csv'

class CharacterStats
  STATS_CSV_PATH = File.join(Rails.root, 'db', 'character_stats.csv')
  
  @stats_by_level = {}
  
  class << self
    def load_stats
      return @stats_by_level if @stats_by_level.any?
      
      CSV.foreach(STATS_CSV_PATH, headers: true) do |row|
        level = row['Level'].to_i
        @stats_by_level[level] = {
          base_attack: row['BaseAttack'].to_i,
          base_defend: row['BaseDefend'].to_i,
          hp: row['HP'].to_i,
          brain: row['Brain'].to_i,
          knowledge: row['Knowledge'].to_i,
          coding: row['Coding'].to_i,
          algorithm: row['Algorithm'].to_i,
          caffeine: row['Caffeine'].to_i,
          luck: row['Luck'].to_i
        }
      end
      
      @stats_by_level
    end
    
    def for_level(level)
      load_stats
      @stats_by_level[level] || @stats_by_level[1]
    end
    
    def get_stats_hash(level)
      for_level(level)
    end
  end
end
