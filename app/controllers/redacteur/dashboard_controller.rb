
module Redacteur
  class DashboardController < Redacteur::BaseController
    def index
      # Liste des 10 derniers articles de l'utilisateur connecté, ordonnés par date de création
      @articles = current_user.articles.order(created_at: :desc).limit(10)

      # Statistiques simples
      @total_articles = current_user.articles.count

      # Nombre d'articles publiés (status = 'published' supposé)
      @published_count = current_user.articles.where(status: 'published').count

      # Nombre d'articles en brouillon (status = 'draft' supposé)
      @draft_count = current_user.articles.where(status: 'draft').count

      # Nombre total de commentaires sur les articles de l'utilisateur
      @comment_count = Comment.joins(:article)
                              .where(articles: { user_id: current_user.id })
                              .count

      # Commentaires récents sur les articles de l'utilisateur connecté
      @recent_comments = Comment.joins(:article)
                                .where(articles: { user_id: current_user.id })
                                .order(created_at: :desc)
                                .limit(5)
    end
  end
end
