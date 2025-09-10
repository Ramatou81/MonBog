
class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  helper_method :current_account

  # Redirige après connexion
  def after_sign_in_path_for(resource)
    case resource.role
    when "admin"
      admin_dashboard_path
    when "redacteur"
      redacteur_dashboard_path
    else
      articles_path
    end
  end

  # Redirige après déconnexion
  def after_sign_out_path_for(resource_or_scope)
    root_path
  end

  # Vérification d'accès admin
  def authenticate_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Vous n'êtes pas autorisé à accéder à cette page."
    end
  end

  # Compte actuel
  def current_account
    current_user&.account
  end

  protected

  # 👇 C’est cette méthode qui autorise les champs supplémentaires
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :account_id])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :account_id])
  end
end

