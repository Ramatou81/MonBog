class RemoveSettingsFromAccounts < ActiveRecord::Migration[7.1]
  def change
    remove_column :accounts, :settings, :text
  end
end
