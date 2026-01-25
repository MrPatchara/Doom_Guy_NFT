class AddStatsToCharacters < ActiveRecord::Migration[8.1]
  def change
    add_column :characters, :level, :integer, default: 1
    add_column :characters, :skill_points, :integer, default: 0
    add_column :characters, :gpa, :integer, default: 100
    add_column :characters, :mp, :integer, default: 1
    add_column :characters, :knowledge, :integer, default: 1
    add_column :characters, :coding, :integer, default: 1
    add_column :characters, :algorithm, :integer, default: 1
    add_column :characters, :engineering_sense, :integer, default: 1
    add_column :characters, :caffeine, :integer, default: 1
    add_column :characters, :luck, :integer, default: 1
  end
end
