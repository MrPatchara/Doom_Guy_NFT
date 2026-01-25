namespace :cleanup do
  desc "Remove all character_equipment and equipment for กางเกงขอทาน (Poor Pants)"
  task poor_pants: :environment do
    eq_ids = Equipment.where(name: "กางเกงขอทาน").pluck(:id)
    ce_count = CharacterEquipment.where(equipment_id: eq_ids).delete_all
    eq_count = Equipment.where(id: eq_ids).delete_all
    puts "Deleted #{ce_count} character_equipment and #{eq_count} equipment records for กางเกงขอทาน."
  end
end
