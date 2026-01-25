class LeaderboardController < ApplicationController
  def index
    @leaders = get_leaderboard
    @current_user_rank = get_user_rank
  end

  def top_miners
    # API endpoint for leaderboard
    render json: {
      leaders: get_leaderboard,
      last_updated: Time.now.to_i
    }
  end

  private

  def get_leaderboard
    # ดึงข้อมูลผู้เล่นจริง เรียงตามเลเวลและ balance (เงินในเกม)
      characters = Character.order(balance: :desc).limit(50)

    leaders = characters.map.with_index(1) do |char, idx|
      {
        rank: idx,
        wallet_address: char.wallet_address,
        balance: char.balance.to_f,
        character_name: char.character_name,
        is_current_user: session[:wallet_address].present? && char.wallet_address == session[:wallet_address]
      }
    end

    # เพิ่ม current user ถ้าไม่ติด top 50
    if session[:wallet_address].present? && !leaders.any? { |l| l[:is_current_user] }
      user = Character.find_by(wallet_address: session[:wallet_address])
      if user
          user_rank = Character.where('balance > ?', user.balance).count + 1
        leaders << {
          rank: user_rank,
          wallet_address: user.wallet_address,
          balance: user.balance.to_f,
          character_name: user.character_name,
          is_current_user: true
        }
      end
    end

    # sort ใหม่ตาม rank เผื่อมี current user เพิ่มท้าย
    leaders.sort_by! { |l| l[:rank] }
    leaders
  end

  def generate_mock_leaders
    # Generate realistic mock leaderboard data
    30.times.map do |i|
      {
        wallet_address: "0x#{SecureRandom.hex(20)}",
        blocks_mined: rand(100..5000) - (i * 50),
        coins_earned: (rand(1000..50000) - (i * 500)).to_f,
        hashrate: rand(100..10000).to_f,
        is_current_user: false
      }
    end
  end

  def get_user_rank
    return nil unless session[:wallet_address].present?
    
    leaders = get_leaderboard
    user_entry = leaders.find { |l| l[:is_current_user] }
    user_entry ? user_entry[:rank] : nil
  end
end
