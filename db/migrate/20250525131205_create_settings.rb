class CreateSettings < ActiveRecord::Migration[7.1]
  def change
    create_table :settings do |t|
      t.string :key
      t.string :value
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end
  end
end
