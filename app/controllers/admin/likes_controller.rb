
# app/controllers/admin/likes_controller.rb
module Admin
  class LikesController < Admin::BaseController
    def index
     @likes = Like.includes(:user, :article)
             .where(account_id: current_user.account_id)
             .order(created_at: :desc)

    end
  end
end
