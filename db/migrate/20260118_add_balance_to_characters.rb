class AddBalanceToCharacters < ActiveRecord::Migration[6.1]
  def change
    add_column :characters, :balance, :decimal, precision: 18, scale: 2, default: 0, null: false
  end
end
