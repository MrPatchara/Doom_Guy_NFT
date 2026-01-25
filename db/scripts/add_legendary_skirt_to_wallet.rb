character = Character.find_by(wallet_address: "0x27d260ab8cacbd35a0c5678a1d4b38d918cb6f8e")
equipment = Equipment.find_by(name: "กระโปรง Syntax Error (Compile Failed)", enhancement_level: 10)
if character && equipment
  unless CharacterEquipment.exists?(character_id: character.id, equipment_id: equipment.id, slot_type: "legs")
    CharacterEquipment.create!(character_id: character.id, equipment_id: equipment.id, slot_type: "legs", quantity: 1)
    puts "Added legendary skirt +10 to wallet inventory."
  else
    puts "Already exists in inventory."
  end
else
  puts "Character or equipment not found."
end