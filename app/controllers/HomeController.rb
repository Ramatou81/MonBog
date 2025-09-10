
class HomeController < ApplicationController
  def index
    @articles = Article.published.order(created_at: :desc).limit(10)
    @user = User.new #
  end
end
