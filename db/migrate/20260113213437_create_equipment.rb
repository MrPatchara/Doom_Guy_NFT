class CreateEquipment < ActiveRecord::Migration[7.1]
  def change
    create_table :equipment do |t|
      t.string :name, null: false
      t.string :equipment_type, null: false  # หมวก, เสื้อ, กางเกง, รองเท้า, อาวุธ
      t.text :description
      t.string :rarity  # common, uncommon, rare, epic, legendary
      
      # stat bonuses
      t.integer :hp_bonus, default: 0
      t.integer :attack_bonus, default: 0
      t.integer :defend_bonus, default: 0
      t.integer :brain_bonus, default: 0
      t.integer :knowledge_bonus, default: 0
      t.integer :coding_bonus, default: 0
      t.integer :algorithm_bonus, default: 0
      t.integer :caffeine_bonus, default: 0
      t.integer :luck_bonus, default: 0
      
      # special ability (ตีบวก)
      t.string :special_ability
      t.text :special_ability_description
      
      # image path
      t.string :image_path
      
      t.timestamps
    end
    
    add_index :equipment, :equipment_type
    add_index :equipment, :rarity
  end
end
