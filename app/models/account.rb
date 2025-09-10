
class Account < ApplicationRecord
  has_many :users, dependent: :destroy
  has_many :articles, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :categories, dependent: :destroy
  has_many :settings, dependent: :destroy

  validates :name, presence: true

  def setting(key)
    settings.find_by(key: key.to_s)&.value
  end

  def setting_typed(key, type=:string)
    val = setting(key)
    case type
    when :boolean
      ActiveModel::Type::Boolean.new.cast(val)
    when :integer
      val.to_i
    else
      val.to_s
    end
  end

  def set_setting(key, value)
    setting_record = settings.find_or_initialize_by(key: key.to_s)
    setting_record.update(value: value)
  end

  def comments_enabled?
    setting_typed(:allow_comments, :boolean)
  end

  def articles_per_page
    setting_typed(:posts_per_page, :integer).presence || 10
  end

  def theme
    setting(:theme) || 'light'
  end

  def admins
    users.where(role: 'admin')
  end

  def editors
    users.where(role: 'redacteur') # sans accent pour uniformité
  end

  def readers
    users.where(role: 'lecteur')
  end
end
