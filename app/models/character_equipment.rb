class CharacterEquipment < ApplicationRecord
  self.table_name = "character_equipment"
  
  belongs_to :character
  belongs_to :equipment

  validates :character_id, :equipment_id, :slot_type, presence: true
  validates :slot_type, inclusion: { in: %w(head chest legs feet weapon inventory) }
  validates :quantity, numericality: { greater_than: 0 }
end
