
class CommentsController < ApplicationController
  before_action :set_article
  before_action :set_comment, only: %i[edit update destroy]
  before_action :authenticate_user!, except: [:index]
  before_action :authorize_user!, only: %i[edit update destroy]

  def index
    if current_user&.admin?
      # Admin voit tous les commentaires
      @comments = @article.comments.order(created_at: :desc)
    elsif current_user&.redacteur?
      # Rédacteur voit tous ses commentaires, tous statuts confondus
      @comments = @article.comments.where(user: current_user).order(created_at: :desc)
    else
      # Lecteurs et non connectés voient uniquement accepted + archived
      @comments = @article.comments.where(status: [:accepted, :archived]).order(created_at: :desc)
    end
  end

  def create
    unless can_comment?(current_user, @article.account)
      redirect_to article_path(@article.secure_id), alert: "Vous ne pouvez pas commenter cet article." and return
    end

    @comment = @article.comments.new(comment_params_for_create)
    @comment.user = current_user
    @comment.account = current_user.account

    if @comment.save
      redirect_to article_path(@article.secure_id), notice: "Commentaire ajouté avec succès."
    else
      # Recharger commentaires accepted et archived pour la vue en cas d'erreur
      @comments = @article.comments.where(status: [:accepted, :archived]).order(created_at: :desc)
      render 'articles/show', status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # Les admins peuvent modifier tous les champs, les autres pas le statut
    permitted_params = current_user.admin? ? comment_params : comment_params.except(:status)

    if @comment.update(permitted_params)
      redirect_to article_path(@article.secure_id), notice: "Commentaire modifié."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    redirect_to article_path(@article.secure_id), notice: "Commentaire supprimé."
  end

  private

  def set_article
    @article = Article.find_by!(secure_id: params[:article_secure_id] || params[:article_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to articles_path, alert: "Article non trouvé."
  end

  def set_comment
    @comment = @article.comments.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to article_path(@article.secure_id), alert: "Commentaire non trouvé."
  end

  def comment_params
    params.require(:comment).permit(:author, :content, :status)
  end

  def comment_params_for_create
    # Le statut est forcé à default (ex: pending) à la création, donc on ne le permet pas dans params
    params.require(:comment).permit(:author, :content)
  end

  def authorize_user!
    # Autoriser si admin ou si propriétaire du commentaire
    unless current_user.admin? || @comment.user_id == current_user.id
      redirect_to article_path(@article.secure_id), alert: "Vous n’êtes pas autorisé à effectuer cette action."
    end
  end

  def can_comment?(user, account)
    return false unless user

    # Admins et rédacteurs peuvent toujours commenter
    return true if user.admin? || user.redacteur?

    # Lecteurs peuvent commenter si l’option est activée sur le compte
    if user.role == 'lecteur'
      account.comments_enabled?
    else
      false
    end
  end
end
