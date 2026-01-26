class Transaction < ApplicationRecord
  # Transaction types: deposit, withdraw, transfer, etc.
  validates :wallet_address, presence: true
  validates :tx_type, presence: true
  validates :amount, presence: true
end
