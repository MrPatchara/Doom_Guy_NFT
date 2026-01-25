class Equipment < ApplicationRecord
  has_many :character_equipment
  has_many :characters, through: :character_equipment

  validates :name, :equipment_type, presence: true
  validates :equipment_type, inclusion: { in: %w(หมวก เสื้อ กางเกง รองเท้า อาวุธ) }
  validates :rarity, inclusion: { in: %w(common uncommon rare epic legendary boss) }, allow_nil: true
  validates :special_ability, :special_ability_description, presence: true, if: :is_weapon?

  EQUIPMENT_TYPES = {
    หมวก: 'head',
    เสื้อ: 'chest',
    กางเกง: 'legs',
    รองเท้า: 'feet',
    อาวุธ: 'weapon'
  }.freeze

  RARITIES = {
    common: 'ธรรมดา',
    uncommon: 'หายาก',
    rare: 'ที่หาได้ยาก',
    epic: 'มหาสงคราม',
    legendary: 'ตำนาน',
    boss: 'ระดับบอส'
  }.freeze

  def stat_bonuses
    {
      hp: hp_bonus,
      attack: attack_bonus,
      defend: defend_bonus,
      brain: brain_bonus,
      knowledge: knowledge_bonus,
      coding: coding_bonus,
      algorithm: algorithm_bonus,
      caffeine: caffeine_bonus,
      luck: luck_bonus,
      avoid: respond_to?(:avoid_bonus) ? avoid_bonus : 0
    }
  end

  private

  def is_weapon?
    equipment_type == 'อาวุธ'
  end
end
