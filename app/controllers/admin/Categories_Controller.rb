

module Admin
  class CategoriesController < Admin::BaseController
   before_action :authorize_admin_or_redacteur!, only: [:index, :new, :create, :edit, :update]
before_action :authorize_admin!, only: [:destroy]
 before_action :set_category, only: [:edit, :update, :destroy]  # <-- ajouté ici


    def index
      @categories = current_account.categories.ordered
    end

    def new
      @category = current_account.categories.new
    end

    def create
      @category = current_account.categories.new(category_params)
      if @category.save
        redirect_to admin_categories_path, notice: "Catégorie créée avec succès."
      else
        render :new
      end
    end

    def edit
    end

    def update
      if @category.update(category_params)
        redirect_to admin_categories_path, notice: "Catégorie mise à jour."
      else
        render :edit
      end
    end

    def destroy
      if @category.destroy
        redirect_to admin_categories_path, notice: "Catégorie supprimée."
      else
        redirect_to admin_categories_path, alert: "Impossible de supprimer cette catégorie (elle est peut-être utilisée)."
      end
    end

    private

   def authorize_admin!
  redirect_to root_path, alert: "Accès refusé." unless current_user.role == "admin"
end

def authorize_admin_or_redacteur!
  unless current_user.role.in?(["admin", "redacteur"])
    redirect_to root_path, alert: "Accès refusé."
  end
end

    def set_category
      @category = current_account.categories.find(params[:id])
    end

    def category_params
      params.require(:category).permit(:name, :description)
    end
  end
end
