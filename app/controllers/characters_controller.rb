class CharactersController < ApplicationController
  before_action :require_wallet_address
  before_action :set_character, only: [:show]

  def new
    @character = Character.new
  end

  def show
    # Show inventory and character stats
    @character_equipments = @character.character_equipments.includes(:equipment).where(slot_type: 'inventory').order(slot_position: :asc)
    
    # Load equipped items
    @equipped_head = @character.character_equipments.includes(:equipment).find_by(slot_type: 'head')
    @equipped_chest = @character.character_equipments.includes(:equipment).find_by(slot_type: 'chest')
    @equipped_legs = @character.character_equipments.includes(:equipment).find_by(slot_type: 'legs')
    @equipped_feet = @character.character_equipments.includes(:equipment).find_by(slot_type: 'feet')
    @equipped_weapon = @character.character_equipments.includes(:equipment).find_by(slot_type: 'weapon')
  end

  def create
    wallet_address = session[:wallet_address]
    
    # Check if character already exists for this wallet
    if Character.exists?(wallet_address: wallet_address)
      redirect_to root_path, alert: 'Character already exists for this wallet'
      return
    end

    @character = Character.new(character_params)
    @character.wallet_address = wallet_address
    
    if @character.character_name.blank? || @character.character_name.length > 20
      @character.errors.add(:character_name, 'must be between 1 and 20 characters')
      render :new, status: :unprocessable_entity
      return
    end

    if @character.save
      session[:character_id] = @character.id
      redirect_to root_path, notice: 'Character created successfully!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def equip_item
    character = Character.find_by(wallet_address: session[:wallet_address])
    char_equipment = CharacterEquipment.find(params[:character_equipment_id])
    
    # Validate ownership
    if char_equipment.character_id != character.id
      render json: { success: false, error: 'Unauthorized' }, status: :unauthorized
      return
    end

    # Map equipment type to slot type
    slot_type_map = {
      'หมวก' => 'head',
      'เสื้อ' => 'chest',
      'กางเกง' => 'legs',
      'รองเท้า' => 'feet',
      'อาวุธ' => 'weapon'
    }
    
    equipment_type = params[:equipment_type]
    target_slot = slot_type_map[equipment_type]
    
    if target_slot.nil?
      render json: { success: false, error: 'ประเภทอุปกรณ์ไม่ถูกต้อง' }
      return
    end

    # Check if slot is already occupied
    existing_equipment = character.character_equipments.find_by(slot_type: target_slot)
    
    if existing_equipment
      render json: { success: false, error: 'ต้องถอดอุปกรณ์เดิมออกก่อน' }
      return
    end

    # Move item from inventory to equipment slot
    char_equipment.update(slot_type: target_slot, slot_position: 0)
    
    render json: { success: true }
  end

  def unequip_item
    character = Character.find_by(wallet_address: session[:wallet_address])
    char_equipment = CharacterEquipment.find(params[:character_equipment_id])
    
    # Validate ownership
    if char_equipment.character_id != character.id
      render json: { success: false, error: 'Unauthorized' }, status: :unauthorized
      return
    end

    # Find next available inventory slot
    max_slot = character.character_equipments.where(slot_type: 'inventory').maximum(:slot_position) || -1
    next_slot = max_slot + 1

    # Move item back to inventory
    char_equipment.update(slot_type: 'inventory', slot_position: next_slot)
    
    render json: { success: true }
  end

  def delete_item
    character = Character.find_by(wallet_address: session[:wallet_address])
    char_equipment = CharacterEquipment.find(params[:character_equipment_id])
    
    # Validate ownership
    if char_equipment.character_id != character.id
      render json: { success: false, error: 'Unauthorized' }, status: :unauthorized
      return
    end

    # Delete the item permanently
    char_equipment.destroy
    
    render json: { success: true }
  end

  private

  def set_character
    @character = Character.find_by(wallet_address: session[:wallet_address])
    redirect_to new_character_path, alert: 'Please create your character first' unless @character
  end

  def require_wallet_address
    redirect_to root_path, alert: 'Please connect your wallet first' if session[:wallet_address].blank?
  end

  def character_params
    params.require(:character).permit(:character_name, :gender)
  end
end
