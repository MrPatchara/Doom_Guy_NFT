class AddGenderToCharacters < ActiveRecord::Migration[6.1]
  def change
    add_column :characters, :gender, :string
  end
end
