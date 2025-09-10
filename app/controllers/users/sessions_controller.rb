
class Users::SessionsController < Devise::SessionsController
  # Redirection après connexion selon rôle
  def after_sign_in_path_for(resource)
    case resource.role
    when 'admin'
      admin_dashboard_path
    when 'redacteur'
      redacteur_dashboard_path
    when 'lecteur'
      articles_path
    else
      root_path
    end
  end

  # Redirection après déconnexion
  def after_sign_out_path_for(resource_or_scope)
    Rails.logger.info "User logged out"
    root_path
  end
end
