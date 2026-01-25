class AddEnhancementLevelToEquipment < ActiveRecord::Migration[7.1]
  def change
    add_column :equipment, :enhancement_level, :integer, default: 0
    add_column :equipment, :base_equipment_id, :integer
    add_column :equipment, :enhancement_bonus_percentage, :decimal, precision: 5, scale: 2
    
    add_index :equipment, :enhancement_level
    add_index :equipment, :base_equipment_id
  end
end
