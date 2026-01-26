class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.string :wallet_address, null: false
      t.string :tx_type, null: false
      t.decimal :amount, precision: 20, scale: 8, null: false
      t.string :to
      t.datetime :timestamp, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.timestamps
    end
    add_index :transactions, :wallet_address
    add_index :transactions, :tx_type
  end
end
