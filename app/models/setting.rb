
class Setting < ApplicationRecord
  # Associations
  belongs_to :account

  # Validations
  validates :key, presence: true, uniqueness: { scope: :account_id }
  validates :value, presence: true

  # Scopes
  scope :by_account, ->(account_id) { where(account_id: account_id) }
  scope :with_key, ->(key) { where(key: key.to_s) }

  # Accès typé à la valeur

  def as_boolean
    ActiveModel::Type::Boolean.new.cast(value)
  end

  def as_integer
    value.to_i
  end

  def as_string
    value.to_s
  end
end
