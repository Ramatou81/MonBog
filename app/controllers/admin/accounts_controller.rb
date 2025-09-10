
module Admin
  class AccountsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_account, only: [:show, :edit, :update]
    before_action :authenticate_admin!, only: [:show, :edit, :update]

    def index
      # Option : ici on pourrait filtrer selon admin global ou pas
      @accounts = Account.all.order(:name)
    end
    
  def new
    @account = Account.new
  end

  def create
  @account = Account.new(account_params)
  if @account.save
    current_user.update(account: @account, role: :admin)
    
    # Redirection selon le rôle
    case current_user.role
    when "admin"
      redirect_to admin_dashboard_path, notice: "Compte créé avec succès."
    when "redacteur"
      redirect_to redacteur_dashboard_path, notice: "Compte créé avec succès."
    else
      redirect_to root_path, notice: "Compte créé avec succès."
    end
  else
    render :new
  end
end


    def show
    end

    def edit
    end

    def update
      if @account.update(account_params)
        redirect_to admin_account_path(@account), notice: "Compte mis à jour avec succès."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_account
      @account = Account.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      redirect_to admin_accounts_path, alert: "Compte non trouvé."
    end

    def account_params
      params.require(:account).permit(:name, :subdomain, settings: {})
    end

   def authenticate_admin!
  unless current_user&.admin?
    redirect_to root_path, alert: "Accès réservé aux administrateurs."
    return
  end

  # Si l'utilisateur est un admin local (lié à un compte), il ne peut voir que son compte
  if current_user.account_id.present? && current_user.account_id != @account.id
    redirect_to root_path, alert: "Vous n'avez pas accès à ce compte."
    end
    end
  end
end
