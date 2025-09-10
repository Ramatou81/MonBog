
class Redacteur::ArticlesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_article, only: [:show, :edit, :update, :destroy]
  before_action :authorize_article!, only: [:show, :edit, :update, :destroy]

  def index
    @articles = if current_user.admin?
      current_account.articles.order(created_at: :desc)
    else
      current_user.articles.order(created_at: :desc) # rédacteur voit uniquement ses articles
    end
  end

  def show
  @comment = Comment.new

  @comments = if current_user.admin?
    @article.comments.order(created_at: :desc)
  else
    @article.comments.order(created_at: :desc)
  end
end



  def new
    @article = current_user.articles.new(account: current_account)
  end

  def create
    @article = current_user.articles.build(article_params)
    @article.account = current_account

    if @article.save
      redirect_to redacteur_article_path(@article.secure_id), notice: "Article créé avec succès."
    else
      Rails.logger.debug @article.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # @article déjà chargé et autorisé
  end

  def update
    if @article.update(article_params)
      redirect_to redacteur_article_path(@article.secure_id), notice: "Article mis à jour avec succès."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    redirect_to redacteur_articles_path, notice: "Article supprimé."
  end

  private

  def set_article
    # Admin peut accéder à tout article, rédacteur uniquement à ses articles dans current_account
    @article = if current_user.admin?
      Article.find_by!(secure_id: params[:secure_id])
    else
      current_user.articles.find_by!(secure_id: params[:secure_id])
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to redacteur_articles_path, alert: "Article introuvable."
  end

  def authorize_article!
    # Admin a tous les droits, sinon vérifier que l'article appartient à current_user
    return if current_user.admin?

    unless @article.user == current_user
      redirect_to redacteur_articles_path, alert: "Accès refusé."
    end
  end

  def article_params
    params.require(:article).permit(:title, :content, :category_id, :status, images: [])
  end
end
