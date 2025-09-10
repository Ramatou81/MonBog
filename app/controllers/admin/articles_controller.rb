
class Admin::ArticlesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_article, only: %i[show edit update destroy]
  before_action :redirect_admin_to_redacteur_if_needed, only: %i[show edit]
  before_action :authorize_admin_or_author!, only: %i[edit update destroy]

  def index
    @articles = if current_user.admin?
                  Article.order(created_at: :desc)
                elsif current_user.account
                  current_user.account.articles.order(created_at: :desc)
                else
                  Article.none
                end
  end

  def show
    @comments = filtered_comments(@article)
  end

  def new
    @article = Article.new
    @categories = current_user.account.categories.ordered
  end

  def create
    @article = current_user.articles.new(article_params)
    @article.account = current_user.account
    @article.published_at ||= Time.current if @article.published?

    if @article.save
      redirect_to admin_article_path(@article.secure_id), notice: "Article créé avec succès."
    else
      @categories = current_user.account.categories.ordered
      flash.now[:alert] = "Une erreur est survenue lors de la création de l'article."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = current_user.account.categories.ordered
  end

  def update
    if @article.update(article_params)
      redirect_to admin_article_path(@article.secure_id), notice: 'Article mis à jour avec succès.'
    else
      @categories = current_user.account.categories.ordered
      flash.now[:alert] = "Une erreur est survenue lors de la mise à jour de l'article."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @article.destroy
      redirect_to admin_articles_path, notice: "Article supprimé avec succès."
    else
      redirect_to admin_articles_path, alert: "Échec de la suppression de l'article."
    end
  end

  private

  def authorize_admin_or_author!
    return if current_user.admin?
    return if current_user.redacteur? && @article.user_id == current_user.id

    redirect_to admin_articles_path, alert: "Accès refusé."
  end

  def set_article
    @article = if current_user.admin?
                 Article.find_by!(secure_id: params[:secure_id])
               else
                 current_user.account.articles.find_by!(secure_id: params[:secure_id])
               end
  rescue ActiveRecord::RecordNotFound
    redirect_to admin_articles_path, alert: "Article non trouvé ou accès non autorisé."
  end

  def article_params
    params.require(:article).permit(:title, :content, :status, :published_at, :category_id, images: [])
  end

  def filtered_comments(article)
    if params[:status].present? && Comment.statuses.key?(params[:status])
      article.comments.where(status: params[:status])
    else
      article.comments
    end
  end

  # Redirection d’un admin vers les routes rédacteur si l’article appartient à un rédacteur
  def redirect_admin_to_redacteur_if_needed
    return unless current_user.admin?
    return unless @article.user.redacteur?

    redirect_to redacteur_article_path(@article.secure_id)
  end
end
