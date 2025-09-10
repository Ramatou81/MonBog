
class LikesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_article
  before_action :authorize_like!

  def create
    @article.likes.find_or_create_by(user: current_user, account_id: current_user.account_id)
    flash[:notice] = "Article liké !"
    redirect_back fallback_location: articles_path
  end

  def destroy
    @article.likes.where(user: current_user, account_id: current_user.account_id).destroy_all
    flash[:notice] = "Like retiré."
    redirect_back fallback_location: articles_path
  end

  private

  def set_article
    secure_id = params[:article_secure_id] || params[:secure_id] || params[:id]
    @article = Article.find_by!(secure_id: secure_id)
  end

  def authorize_like!
    unless current_user.admin? || current_user.redacteur?
      flash[:alert] = "Vous n'êtes pas autorisé à liker cet article."
      redirect_back fallback_location: articles_path
    end
  end
end
