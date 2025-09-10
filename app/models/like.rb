
class Like < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :article
  belongs_to :account

  # Validations
  validates :user_id, uniqueness: { scope: [:article_id, :account_id], message: "a déjà aimé cet article." }

  # Scopes
  scope :by_account, ->(account_id) { where(account_id: account_id) }
  scope :for_article, ->(article_id) { where(article_id: article_id) }
end
