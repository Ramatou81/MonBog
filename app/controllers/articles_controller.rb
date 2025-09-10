
class ArticlesController < ApplicationController
  before_action :set_article, only: %i[show edit update destroy]
  before_action :authenticate_user!, except: %i[index show home]
  before_action :authorize_user!, only: %i[new create edit update destroy]

  # Page d'accueil publique : affiche uniquement les articles publiés
  def home
    @articles = Article.published.order(published_at: :desc)
  end

  # Liste publique des articles publiés
  def index
    @articles = ArticleDecorator.decorate_collection(
      Article.published.includes(:user, :category).order(published_at: :desc)
    )
  end

  # Affichage d’un article
  def show
    if current_user&.admin? && !request.path.start_with?('/admin')
    return redirect_to admin_article_path(@article.secure_id)
  end
    @comments = if current_user&.admin?
      @article.comments.order(created_at: :asc)
    elsif current_user&.redacteur?
      @article.comments.where(user: current_user).order(created_at: :asc)
    else
      # Pour public/lecteur : uniquement accepted et archived
      @article.comments.where(status: [:accepted, :archived]).order(created_at: :asc)
    end

    # Initialiser un nouveau commentaire pour le formulaire
    @comment = Comment.new
  end

  # Formulaire de création d’un article (réservé aux rédacteurs)
  def new
    @article = current_user.articles.build
  end

  # Création d’un article (réservé aux rédacteurs)
  def create
    @article = current_user.articles.new(article_params)
    @article.account = current_user.account
    @article.status ||= 'draft'
    @article.published_at = Time.current if @article.published? && @article.published_at.blank?

    if @article.save
      redirect_to article_path(@article.secure_id), notice: "Article créé avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Edition d’un article (réservé aux rédacteurs sur leurs propres articles)
  def edit
    # Autorisation déjà vérifiée dans authorize_user!
  end

  # Mise à jour d’un article (réservé aux rédacteurs sur leurs propres articles)
  def update
    if @article.update(article_params)
      if @article.published? && @article.published_at.blank?
        @article.update(published_at: Time.current)
      end
      redirect_to article_path(@article.secure_id), notice: "Article modifié avec succès."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Suppression d’un article (réservé aux rédacteurs sur leurs propres articles)
  def destroy
    @article.destroy
    redirect_to articles_path, notice: "Article supprimé avec succès."
  end

  private

  # Trouve l’article par secure_id ou id
  def set_article
    @article = Article.find_by!(secure_id: params[:secure_id] || params[:id])
  end

  # Params autorisés pour création/mise à jour
  def article_params
    params.require(:article).permit(:title, :content, :status, :published_at, :category_id, images: [])
  end

  # Autorisation selon rôle et ownership
  def authorize_user!
    unless user_can_manage_article?
      redirect_to articles_path, alert: "Vous n'êtes pas autorisé à effectuer cette action."
    end
  end

  # Détermine si l'utilisateur peut créer/éditer/supprimer un article ici
  def user_can_manage_article?
    return false unless current_user

    case current_user.role
    when "admin"
      # Admins ne gèrent pas les articles ici, uniquement via interface admin
      false
    when "redacteur"
      if action_name.in?(%w[new create])
        true
      elsif action_name.in?(%w[edit update destroy])
        # L'article doit appartenir à l'utilisateur et au même compte
        @article.user_id == current_user.id && @article.account_id == current_user.account_id
      else
        false
      end
    else
      # Lecteurs ou autres rôles n'ont pas accès à ces actions
      false
    end
  end
end
