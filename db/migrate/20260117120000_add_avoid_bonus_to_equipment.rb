class AddAvoidBonusToEquipment < ActiveRecord::Migration[6.1]
  def change
    add_column :equipment, :avoid_bonus, :integer, default: 0
  end
end
