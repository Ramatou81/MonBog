
module Redacteur
  class CommentsController < Redacteur::BaseController
    before_action :set_article
    before_action :set_comment, only: [:edit, :update, :destroy, :show, :update_status]
    before_action :authorize_comment_access!, only: [:edit, :update, :destroy, :show]
    before_action :authorize_status_change!, only: [:update_status]

    VALID_STATUSES = Comment.statuses.keys


    def index
      # Récupérer tous les commentaires de TOUS les articles du rédacteur
      @comments = Comment.joins(:article)
                         .where(articles: { user_id: current_user.id })
                         .includes(:article)
                         .order(created_at: :desc)
    end

    def create
      @comment = @article.comments.build(comment_params)
      @comment.user = current_user
      @comment.account = current_account

      # Auto-acceptation si le rédacteur commente SON article
      @comment.status = (@article.user == current_user) ? "accepted" : "rejected"

      if @comment.save
        redirect_to redacteur_article_path(@article.secure_id), notice: "Commentaire ajouté."
      else
        @comments = @article.comments.order(created_at: :desc)
        render "redacteur/articles/show", status: :unprocessable_entity
      end
    end

    def update_status
      new_status = params[:comment][:status]

      if VALID_STATUSES.include?(new_status)
        if @comment.update(status: new_status)
          redirect_to redacteur_article_path(@article.secure_id), notice: "Statut du commentaire mis à jour."
        else
          redirect_to redacteur_article_path(@article.secure_id), alert: "Impossible de mettre à jour le statut."
        end
      else
        redirect_to redacteur_article_path(@article.secure_id), alert: "Statut invalide."
      end
    end

    def show; end

    def edit; end

    def update
      permitted_params = current_user.admin? ? comment_params : comment_params.except(:status)

      if @comment.update(permitted_params)
        redirect_to redacteur_article_path(@article.secure_id), notice: "Commentaire mis à jour."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @comment.destroy
      redirect_to redacteur_article_path(@article.secure_id), notice: "Commentaire supprimé."
    end

    private

    def set_article
      @article = current_account.articles.find_by(secure_id: params[:article_secure_id])
      redirect_to redacteur_articles_path, alert: "Article introuvable." unless @article
    end

    def set_comment
      @comment = @article.comments.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      redirect_to redacteur_article_path(@article.secure_id), alert: "Commentaire introuvable."
    end

    def authorize_comment_access!
      return if current_user.admin?
      unless @comment.user == current_user || @article.user == current_user
        redirect_to redacteur_article_path(@article.secure_id), alert: "Accès refusé à ce commentaire."
      end
    end

    def authorize_status_change!
      redirect_to redacteur_article_path(@article.secure_id), alert: "Accès refusé." unless current_user.admin?
    end

    def comment_params
      permitted = [:author, :content]
      permitted << :status if current_user.admin?
      params.require(:comment).permit(permitted)
    end
  end
end
