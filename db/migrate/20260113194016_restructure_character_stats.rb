class RestructureCharacterStats < ActiveRecord::Migration[8.1]
  def change
    # Rename existing columns
    rename_column :characters, :gpa, :hp
    rename_column :characters, :mp, :base_attack
    rename_column :characters, :engineering_sense, :base_defend
    
    # Remove skill_points column
    remove_column :characters, :skill_points, :integer
    
    # Set default values for existing columns to match level 1 values from CSV
    change_column_default :characters, :hp, 50
    change_column_default :characters, :base_attack, 5
    change_column_default :characters, :base_defend, 3
    change_column_default :characters, :knowledge, 5
    change_column_default :characters, :coding, 5
    change_column_default :characters, :algorithm, 5
    change_column_default :characters, :caffeine, 5
    change_column_default :characters, :luck, 5
  end
end
