class AddSlotPositionToCharacterEquipment < ActiveRecord::Migration[8.1]
  def change
    add_column :character_equipment, :slot_position, :integer, default: 0
    add_index :character_equipment, [:character_id, :slot_type, :slot_position], name: "index_character_equipment_slots"
  end
end
