
class Comment < ApplicationRecord
  # Associations
  belongs_to :account
  belongs_to :article
  belongs_to :user, optional: true

  # Enum pour la modération
  enum status: { rejected: 0, accepted: 1, archived: 2 }

  # Validations
  validates :author, presence: true
  validates :content, presence: true, length: { minimum: 1, maximum: 1000 }

  # Scopes
  scope :visible, -> { where(status: :accepted) }
  scope :by_account, ->(account_id) { where(account_id: account_id) }
  scope :recent, -> { order(created_at: :desc) }

  # Callbacks
  after_initialize :set_default_status, if: :new_record?

  # Méthodes utilitaires

  # Affiche le nom de l’auteur : nom d’utilisateur si connecté, sinon champ saisi
  def display_author
    user&.name || author
  end

  # Vérifie si le commentaire appartient à un utilisateur donné
  def authored_by?(user)
    self.user_id == user.id
  end

  private

  def set_default_status
    self.status ||= :rejected
  end
end
