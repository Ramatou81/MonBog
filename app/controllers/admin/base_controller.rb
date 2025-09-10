
class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_account_present!
  before_action :authorize_admin!

  helper_method :current_account

  private

  def current_account
    @current_account ||= current_user.account
  end

  def ensure_account_present!
    unless current_account
      sign_out current_user
      redirect_to new_user_session_path, alert: "Aucun compte associé à cet utilisateur."
    end
  end

  def authorize_admin!
    unless current_user.admin?
      # Redirige vers dashboard rédacteur si le user est rédacteur
      if current_user.redacteur?
        redirect_to redacteur_dashboard_path, alert: "Accès réservé aux administrateurs."
      else
        redirect_to root_path, alert: "Accès réservé aux administrateurs."
      end
    end
  end
end
