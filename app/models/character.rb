class Character < ApplicationRecord
  # ...existing code...
  
  before_save :normalize_wallet_address
  
  # ...existing code...
  
  # ...existing code...
  
  private

  def normalize_wallet_address
    self.wallet_address = wallet_address&.downcase if wallet_address.present?
  end
end
