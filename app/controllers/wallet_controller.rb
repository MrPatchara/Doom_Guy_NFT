
# Refactor: ดึงข้อมูลจาก DB แทน session
class WalletController < ApplicationController
  def index
    @wallet_address = session[:wallet_address]
    if @wallet_address.present?
      character = Character.find_by(wallet_address: @wallet_address)
      @balance = character&.balance.to_d || 0.to_d
      @transactions = Transaction.where(wallet_address: @wallet_address).order(created_at: :desc).limit(100)
      @total_withdrawn = @transactions.where(tx_type: 'withdraw').sum(:amount)
    else
      @balance = 0.to_d
      @transactions = []
      @total_withdrawn = 0
    end
  end

  def balance
    wallet_address = session[:wallet_address]
    character = Character.find_by(wallet_address: wallet_address)
    render json: {
      wallet_address: wallet_address,
      balance: character&.balance || 0,
      currency: "DOE"
    }
  end

  def withdraw
    amount = params[:amount].to_f
    wallet_address = session[:wallet_address]
    character = Character.find_by(wallet_address: wallet_address)
    if amount <= 0
      render json: { success: false, error: "จำนวนเงินต้องมากกว่า 0" }, status: :unprocessable_entity
    elsif character.nil? || amount > character.balance
      render json: { success: false, error: "ยอดเงินไม่เพียงพอ" }, status: :unprocessable_entity
    elsif wallet_address.blank?
      render json: { success: false, error: "กรุณาเชื่อมต่อ MetaMask" }, status: :unprocessable_entity
    else
      # Process withdrawal
      character.balance -= amount
      character.save!
      Transaction.create!(wallet_address: wallet_address, tx_type: "withdraw", amount: amount, to: wallet_address, timestamp: Time.now.to_i)
      render json: {
        success: true,
        new_balance: character.balance,
        transaction_id: SecureRandom.hex(32)
      }
    end
  end

  def transactions
    wallet_address = session[:wallet_address]
    txs = Transaction.where(wallet_address: wallet_address).order(created_at: :desc).limit(100)
    render json: {
      transactions: txs,
      total: txs.length
    }
  end

  def latest_balance
    wallet_address = session[:wallet_address]
    character = Character.find_by(wallet_address: wallet_address)
    render json: { balance: character&.balance || 0 }
  end

  def withdraw_signature
    amount = params[:amount].to_f
    amount_wei = (amount * 1e18).to_i
    wallet_address = session[:wallet_address]
    nonce = Time.now.to_i

    # ตรวจสอบสิทธิ์และยอดเหรียญในเกมของ user
    character = Character.find_by(wallet_address: wallet_address)
    if character.nil? || amount <= 0 || amount > character.balance
      render json: { success: false, error: "ยอดเงินไม่เพียงพอหรือข้อมูลไม่ถูกต้อง" }, status: :unprocessable_entity
      return
    end

    contract_address = "0x7b81bff652e5a1a6d196cb721de7e7044a559521"
    mnemonic = "satoshi tuna honey plate add glad salon primary proof find they crop"

    # เรียก Node.js signer.js เพื่อ sign
    require 'open3'
    node_cmd = [
      'node',
      Rails.root.join('signer.js').to_s,
      wallet_address,
      amount_wei.to_s,
      nonce.to_s,
      contract_address,
      *mnemonic.split(' ')
    ]
    signature = nil
    Open3.popen3(*node_cmd) do |stdin, stdout, stderr, wait_thr|
      signature = stdout.read.strip
      Rails.logger.info "signer.js params: #{wallet_address}, #{amount.to_i}, #{nonce}, #{contract_address}"
      Rails.logger.info "signature: #{signature}"
      Rails.logger.info "Node.js stderr: #{stderr.read.strip}"
    end

    # ลดเหรียญในเกมหลัง sign สำเร็จ
    character.balance -= amount
    character.save!
    Transaction.create!(wallet_address: wallet_address, tx_type: "withdraw", amount: amount, to: wallet_address, timestamp: Time.now.to_i)

    render json: {
      success: true,
      amount: amount_wei.to_s,
      nonce: nonce,
      signature: signature
    }
  end


# Transaction model ต้องมี field: wallet_address, tx_type, amount, to, timestamp
end
