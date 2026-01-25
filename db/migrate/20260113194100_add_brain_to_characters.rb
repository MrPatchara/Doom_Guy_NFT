class AddBrainToCharacters < ActiveRecord::Migration[8.1]
  def change
    add_column :characters, :brain, :integer, default: 5
  end
end
