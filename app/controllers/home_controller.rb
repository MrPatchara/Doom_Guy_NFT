class HomeController < ApplicationController
  # Debug endpoint: show wallet status and session
  def debug_wallet_status
    Rails.logger.info "[debug_wallet_status] session[:wallet_address]=#{session[:wallet_address].inspect}"
    character = Character.find_by(wallet_address: session[:wallet_address]) if session[:wallet_address].present?
    render json: {
      session_wallet: session[:wallet_address],
      db_character: character&.attributes,
      db_wallets: Character.pluck(:wallet_address)
    }
  end
  require 'openssl'
  SECRET_KEY = ENV['GAME_SCORE_SECRET'] || 'doomguy_secret_key'

  def claim_score
    Rails.logger.info "[claim_score] session[:wallet_address]=#{session[:wallet_address].inspect} score=#{params[:score].inspect}"
    unless session[:wallet_address].present?
      Rails.logger.warn "[claim_score] No wallet_address in session"
      render json: { success: false, error: 'Not logged in: session[:wallet_address] missing' }, status: :unprocessable_entity
      return
    end
    score = params[:score].to_i
    # ป้องกันการโกง: ไม่ให้ส่ง score ติดลบ หรือเกิน 10,000 ต่อเกม (ปรับตามความเหมาะสม)
    if score <= 0 || score > 10_000
      Rails.logger.warn "[claim_score] Invalid score: #{score}"
      render json: { success: false, error: 'คะแนนไม่ถูกต้อง' }, status: :forbidden
      return
    end
    character = Character.find_by(wallet_address: session[:wallet_address])
    Rails.logger.info "[claim_score] character lookup result: #{character.inspect}"
    if character
      character.balance += score
      character.save!
      Rails.logger.info "[claim_score] New balance: #{character.balance}"
      render json: { success: true, new_balance: character.balance }
    else
      Rails.logger.warn "[claim_score] Character not found for wallet_address=#{session[:wallet_address]}"
      render json: { success: false, error: "Character not found for wallet_address=#{session[:wallet_address]}" }, status: :unprocessable_entity
    end
  end
  def index
    # Check if user has a character
    if session[:wallet_address].present?
      @character = Character.find_by(wallet_address: session[:wallet_address])
    end
  end

  def play_game
    unless session[:wallet_address].present?
      redirect_to root_path, alert: 'Please connect your wallet first'
      return
    end
    character = Character.find_by(wallet_address: session[:wallet_address])
    if character.nil? || character.character_name.blank?
      redirect_to new_character_path, alert: 'กรุณาตั้งชื่อตัวละครก่อนเข้าเล่นเกม'
      return
    end
    # Render Doom-Guy-Jump game page with CSRF token
    render template: 'home/play_game', layout: false
  end

  def connect_wallet
    # Handle MetaMask connection
    wallet_address = params[:wallet_address]&.downcase
    if wallet_address.present?
      session[:wallet_address] = wallet_address
      # Set wallet_balance from Character if exists
      character = Character.find_by(wallet_address: wallet_address)
      session[:wallet_balance] = character&.balance || 0
      render json: { success: true, wallet_address: wallet_address, balance: session[:wallet_balance] }
    else
      render json: { success: false, error: "No wallet address provided" }, status: :unprocessable_entity
    end
  end

  def disconnect_wallet
    session.delete(:wallet_address)
    session.delete(:character_id)
    render json: { success: true }
  end

  def wallet_status
    render json: { 
      connected: session[:wallet_address].present?,
      wallet_address: session[:wallet_address]
    }
  end

  def use_test_character
    # For development: quickly test with Patchara's character
    test_wallet = "0x7cf9fb9c82ed6d5abf0326b98332fa172242cfb9"
    session[:wallet_address] = test_wallet
    
    character = Character.find_by(wallet_address: test_wallet)
    if character
      session[:character_id] = character.id
      redirect_to inventory_path, notice: "Using test character: #{character.character_name}"
    else
      redirect_to root_path, alert: "Test character not found"
    end
  end
end
