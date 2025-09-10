
class Admin::SettingsController < Admin::BaseController
  before_action :authorize_admin!
  before_action :set_setting, only: [:edit, :update]

  def index
  @settings = current_account.settings.each_with_object({}) do |setting, hash|
    hash[setting.key] = setting
  end
end


  def edit
    # @setting déjà chargé
  end

  def update
    if @setting.update(setting_params)
      redirect_to admin_settings_path, notice: "Réglage « #{@setting.key} » mis à jour avec succès."
    else
      flash.now[:alert] = "La mise à jour a échoué : #{@setting.errors.full_messages.to_sentence}"
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def authorize_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "Accès réservé aux administrateurs."
    end
  end

  def set_setting
    @setting = current_account.settings.find_by(id: params[:id])
    unless @setting
      redirect_to admin_settings_path, alert: "Réglage introuvable ou non accessible."
    end
  end

  def setting_params
    # Autorise uniquement la modification de la valeur
    params.require(:setting).permit(:value)
  end
end
