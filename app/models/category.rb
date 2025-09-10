
class Category < ApplicationRecord
  # Associations
  belongs_to :account
  has_many :articles, dependent: :restrict_with_error

  # Validations
  validates :name, presence: true, uniqueness: { scope: :account_id }, length: { maximum: 50 }
  validates :description, length: { maximum: 255 }, allow_blank: true

  # Scopes
  scope :by_account, ->(account_id) { where(account_id: account_id) }
  scope :ordered, -> { order(:name) }

  # Méthodes utilitaires
  def article_count
    articles.count
  end
end
