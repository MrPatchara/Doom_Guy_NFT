class CreateCharacterEquipment < ActiveRecord::Migration[7.1]
  def change
    create_table :character_equipment do |t|
      t.references :character, null: false, foreign_key: true
      t.references :equipment, null: false, foreign_key: true
      t.string :slot_type, null: false  # head, chest, legs, feet, weapon
      t.integer :quantity, default: 1

      t.timestamps
    end
    
    add_index :character_equipment, [:character_id, :slot_type], unique: false
  end
end
