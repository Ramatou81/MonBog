
class CreateTestModels < ActiveRecord::Migration[7.0]
  def change
    unless column_exists?(:comments, :status)
      add_column :comments, :status, :integer, default: 0
    end
  end
end
