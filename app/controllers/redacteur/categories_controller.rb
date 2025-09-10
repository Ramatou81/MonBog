
# app/controllers/redacteur/categories_controller.rb
module Redacteur
  class CategoriesController < ApplicationController
    def index
      @categories = current_account.categories
    end

    def new
      @category = current_account.categories.new
    end

    def create
      @category = current_account.categories.new(category_params)
      if @category.save
        redirect_to redacteur_categories_path, notice: "Catégorie créée."
      else
        render :new
      end
    end

    def edit
      @category = current_account.categories.find(params[:id])
    end

    def update
      @category = current_account.categories.find(params[:id])
      if @category.update(category_params)
        redirect_to redacteur_categories_path, notice: "Catégorie mise à jour."
      else
        render :edit
      end
    end

    def destroy
      @category = current_account.categories.find(params[:id])
      @category.destroy
      redirect_to redacteur_categories_path, notice: "Catégorie supprimée."
    end

    private

    def category_params
      params.require(:category).permit(:name, :description)
    end
  end
end
