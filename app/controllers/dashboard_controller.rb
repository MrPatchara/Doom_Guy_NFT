class DashboardController < ApplicationController
  def index
    # Main dashboard with mining stats
    @current_wallet = session[:wallet_address]
    if @current_wallet.present?
      character = Character.find_by(wallet_address: @current_wallet)
      if character.nil? || character.character_name.blank?
        redirect_to new_character_path, alert: 'กรุณาตั้งชื่อตัวละครก่อนใช้งาน Dashboard'
        return
      end
    end
    @user_stats = get_user_mining_stats
  end

  def mining_stats
    # API endpoint for real-time stats
    render json: {
      total_blocks_mined: session[:total_blocks_mined] || 0,
      total_coins_earned: session[:total_coins_earned] || 0,
      current_hashrate: session[:current_hashrate] || 0,
      mining_difficulty: current_difficulty,
      wallet_balance: session[:wallet_balance] || 0
    }
  end

  def submit_block
    # Submit mined block
    block_data = params[:block]

    if valid_block?(block_data)
      # Always set difficulty and reward to 5
      fixed_reward = 5.0
      session[:total_blocks_mined] = (session[:total_blocks_mined].to_i || 0) + 1
      session[:total_coins_earned] = (session[:total_coins_earned].to_f || 0.0) + fixed_reward
      session[:wallet_balance] = (session[:wallet_balance].to_f || 0.0) + fixed_reward
      session[:current_hashrate] = block_data[:hashrate].to_f

      # Update Character balance in DB if wallet is connected
      if session[:wallet_address].present?
        character = Character.find_by(wallet_address: session[:wallet_address])
        if character
          character.balance = (character.balance.to_f || 0.0) + fixed_reward
          character.save!
        end
      end

      render json: {
        success: true,
        block_number: session[:total_blocks_mined],
        reward: fixed_reward,
        new_balance: session[:wallet_balance]
      }
    else
      render json: { success: false, error: "Invalid block" }, status: :unprocessable_entity
    end
  end

  private

  def get_user_mining_stats
    {
      total_blocks: session[:total_blocks_mined] || 0,
      total_coins: session[:total_coins_earned] || 0,
      wallet_balance: session[:wallet_balance] || 0,
      hashrate: session[:current_hashrate] || 0
    }
  end

  def current_difficulty
    # Set difficulty to 5
    5
  end

  def valid_block?(block_data)
    return false unless block_data[:hash].present?
    return false unless block_data[:nonce].present?
    
    # Verify hash starts with required zeros
    difficulty = current_difficulty
    block_data[:hash].start_with?("0" * difficulty)
  end
end
