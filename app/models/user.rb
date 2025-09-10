
class User < ApplicationRecord
  # Authentification via Devise
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  belongs_to :account
  has_many :articles, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  # Enum pour les rôles (en français mais en snake_case)
  enum role: { lecteur: 0, redacteur: 1, admin: 2 }

  # Validations
  validates :role, presence: true
  validates :name, presence: true, length: { maximum: 100 }

  # Rôle par défaut
  after_initialize :set_default_role, if: :new_record?

  # Scopes
  scope :by_account, ->(account_id) { where(account_id: account_id) }
  scope :admins, -> { where(role: :admin) }
  scope :redacteurs, -> { where(role: :redacteur) }
  scope :lecteurs, -> { where(role: :lecteur) }

  # Méthodes de rôle
  def admin?
    role == "admin"
  end

  def redacteur?
    role == "redacteur"
  end

  def lecteur?
    role == "lecteur"
  end

  private

  def set_default_role
  self.role = "lecteur" if self.role.blank? || !User.roles.keys.include?(self.role)
end

end
