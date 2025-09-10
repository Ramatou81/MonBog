
module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :authenticate_admin!

    def index
      # Tous les utilisateurs sont liés à un compte
      account = current_user.account

      @recent_articles = account.articles
                                .order(published_at: :desc)
                                .page(params[:page])
                                .per(6)

      @comments_count = Comment.joins(:article)
                               .where(articles: { account_id: account.id })
                               .count

      @articles_count = account.articles.count
    end

    private

    def authenticate_admin!
      unless current_user&.admin?
        redirect_to root_path, alert: "Vous n'êtes pas autorisé à accéder à cette page."
      end
    end
  end
end
