module EquipmentHelper
  def equipment_data_attributes(char_equipment, slot_type)
    return {} unless char_equipment
    
    equipment = char_equipment.equipment
    {
      'character-equipment-id': char_equipment.id,
      'equipment-id': equipment.id,
      'equipment-name': equipment.name,
      'equipment-type': equipment.equipment_type,
      'rarity': equipment.rarity || '',
      'enhancement': equipment.enhancement_level,
      'description': equipment.description,
      'hp-bonus': equipment.hp_bonus || 0,
      'attack-bonus': equipment.attack_bonus || 0,
      'defend-bonus': equipment.defend_bonus || 0,
      'brain-bonus': equipment.brain_bonus || 0,
      'knowledge-bonus': equipment.knowledge_bonus || 0,
      'coding-bonus': equipment.coding_bonus || 0,
      'algorithm-bonus': equipment.algorithm_bonus || 0,
      'caffeine-bonus': equipment.caffeine_bonus || 0,
      'luck-bonus': equipment.luck_bonus || 0,
      'special-ability': equipment.special_ability || '',
      'special-ability-description': equipment.special_ability_description || '',
      'slot-type': slot_type
    }
  end
end
