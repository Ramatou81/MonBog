class AddAccountToComments < ActiveRecord::Migration[7.1]
  def change
    add_reference :comments, :account, foreign_key: true

    
  end
end
