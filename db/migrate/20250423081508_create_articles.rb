class CreateArticles < ActiveRecord::Migration[7.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.text :content, null: false
      t.string :secure_id, null: false, unique: true
      t.integer :status, default: 0, null: false  # draft by default
      t.datetime :published_at
      t.references :user, null: false, foreign_key: true
      t.references :account, null: false, foreign_key: true
      t.references :category, foreign_key: true
      
      t.timestamps
    end

    add_index :articles, :secure_id, unique: true
  end
end
