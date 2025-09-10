
class Admin::CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_article, if: -> { params[:article_secure_id].present? }
  before_action :set_comment, only: [:show, :edit, :update, :destroy, :update_status]
  before_action :authorize_admin_or_author!, only: [:edit, :update, :destroy, :update_status]
  before_action :verify_comment_article_consistency, if: -> { @article.present? }, only: [:show, :edit, :update, :destroy, :update_status]
  before_action :redirect_admin_to_redacteur_if_needed, only: [:show, :edit]

  def index
    if current_user.admin?
      @comments = Comment.includes(:article).order(created_at: :desc)
    elsif current_user.redacteur?
      @comments = current_user.comments.includes(:article).order(created_at: :desc)
    else
      redirect_to root_path, alert: "Accès réservé."
      @comments = Comment.none
    end
  end

  def show
    # Juste des logs pour admin
    if current_user.admin?
      Rails.logger.info "Admin consulte article ID=#{@article.id} utilisateur #{@article.user_id}" if @article.user_id != current_user.id
      Rails.logger.info "Admin consulte commentaire ID=#{@comment.id} utilisateur #{@comment.user_id}" if @comment.user_id != current_user.id
    end
  end

  def new
    @comment = @article.comments.build
  end

  def create
    # Limite pour rédacteur : commenter uniquement articles de son compte
    unless current_user.admin? || @article.account == current_user.account
      redirect_to admin_article_path(@article.secure_id), alert: "Accès refusé pour commenter cet article." and return
    end

    @comment = @article.comments.new(comment_params)
    @comment.user = current_user
    @comment.account = current_user.account

    # Par défaut statut rejeted sauf si admin ou auteur de l'article
    @comment.status = if current_user.admin? || @article.user == current_user
                        "accepted"
                      else
                        "rejeted"
                      end

    if @comment.save
      redirect_to admin_article_path(@article.secure_id), notice: 'Commentaire ajouté avec succès.'
    else
      flash.now[:alert] = "Erreur lors de l’ajout du commentaire : #{@comment.errors.full_messages.join(', ')}"
      render 'admin/articles/show', status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @comment.update(comment_params)
      redirect_to admin_article_path(@comment.article.secure_id), notice: "Commentaire mis à jour avec succès."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def update_status
    new_status = params[:status]

    if Comment.statuses.key?(new_status)
      if @comment.status != new_status
        @comment.update(status: new_status)
        flash[:notice] = "Statut du commentaire mis à jour."
      else
        flash[:notice] = "Le commentaire a déjà ce statut."
      end
    else
      flash[:alert] = "Statut invalide."
    end

    redirect_to admin_article_path(@comment.article.secure_id)
  end

  def destroy
    article = @comment.article
    @comment.destroy

    if article.present?
      redirect_to admin_article_path(article.secure_id), notice: "Commentaire supprimé."
    else
      redirect_to admin_comments_path, alert: "Commentaire supprimé. Article non trouvé."
    end
  end

  private

  def set_article
    @article = if current_user.admin?
                 Article.find_by(secure_id: params[:article_secure_id]) || Article.find_by(id: params[:article_secure_id])
               else
                 current_user.account.articles.find_by(secure_id: params[:article_secure_id]) || current_user.account.articles.find_by(id: params[:article_secure_id])
               end

    redirect_to admin_articles_path, alert: "Article non trouvé ou accès refusé." unless @article
  end

  def set_comment
    @comment = if current_user.admin?
                 Comment.find_by(id: params[:id])
               else
                 current_user.account.comments.find_by(id: params[:id])
               end

    redirect_to admin_articles_path, alert: "Commentaire introuvable ou accès refusé." unless @comment
  end

  def authorize_admin_or_author!
    return if current_user.admin?
    return if current_user.redacteur? && @comment&.user_id == current_user.id

    redirect_to admin_comments_path, alert: "Accès refusé."
  end

  def verify_comment_article_consistency
    if @comment.article_id != @article.id
      redirect_to admin_articles_path, alert: "Le commentaire ne correspond pas à cet article."
    end
  end

  def comment_params
    params.require(:comment).permit(:author, :content, :status)
  end

  def redirect_admin_to_redacteur_if_needed
    return unless current_user.admin?
    return unless @comment&.user&.redacteur?

    redirect_to url_for(
      controller: '/redacteur/comments',
      action: action_name,
      article_secure_id: @comment.article.secure_id,
      id: @comment.id
    ) and return
  end
end
