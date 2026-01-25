class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.string :wallet_address
      t.string :character_name
      t.string :gender

      t.timestamps
    end
    
    add_index :characters, :wallet_address, unique: true
  end
end
