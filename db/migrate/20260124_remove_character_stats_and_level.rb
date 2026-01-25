class RemoveCharacterStatsAndLevel < ActiveRecord::Migration[6.1]
  def change
    remove_column :characters, :algorithm, :integer
    remove_column :characters, :base_attack, :integer
    remove_column :characters, :base_defend, :integer
    remove_column :characters, :brain, :integer
    remove_column :characters, :caffeine, :integer
    remove_column :characters, :coding, :integer
    remove_column :characters, :gender, :string
    remove_column :characters, :hp, :integer
    remove_column :characters, :knowledge, :integer
    remove_column :characters, :level, :integer
    remove_column :characters, :luck, :integer
  end
end
