
class Article < ApplicationRecord
  before_validation :generate_secure_id, on: :create
  before_save :set_published_at, if: :publishing_now?

  validates :title, presence: true, length: { minimum: 5, maximum: 100 }
  validates :content, presence: true, length: { minimum: 5, maximum: 10000 }
  validates :secure_id, presence: true, uniqueness: true

  enum status: { draft: 0, published: 1, archived: 2 }

  belongs_to :user
  belongs_to :account
  belongs_to :category, optional: true

  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  # Selon besoin, un seul fichier ou plusieurs
   #has_one_attached :image
  has_many_attached :images

  alias_method :author, :user

  scope :recent, -> { order(published_at: :desc) }
  scope :published, -> { where(status: :published) }
  scope :by_account, ->(account_id) { where(account_id: account_id) }

  def to_param
    secure_id
  end

  def authored_by?(user)
    user && self.user_id == user.id
  end

  def liked_by?(user)
    user && likes.exists?(user_id: user.id)
  end

  private

  def generate_secure_id
    loop do
      self.secure_id = SecureRandom.hex(10)
      break unless Article.exists?(secure_id: secure_id)
    end
  end

  def publishing_now?
    status_changed? && published? && published_at.blank?
  end

  def set_published_at
    self.published_at = Time.current
  end
end
