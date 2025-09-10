
class Redacteur::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_account_present!
  before_action :authorize_redacteur!

  helper_method :current_account

  private

  def ensure_account_present!
    unless current_account
      sign_out current_user
      redirect_to new_user_session_path, alert: "Aucun compte associé à cet utilisateur."
    end
  end

  def authorize_redacteur!
  Rails.logger.debug "authorize_redacteur! called for user: #{current_user.email} with role: #{current_user.role}"
  unless current_user&.role.in?(%w[redacteur admin])
    Rails.logger.debug "Access denied for #{current_user.email}"
    redirect_to redacteur_dashboard_path, alert: "Accès réservé aux rédacteurs."
  end
end


  def current_account
    @current_account ||= current_user.account
  end
end
