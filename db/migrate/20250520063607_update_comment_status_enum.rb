class UpdateCommentStatusEnum < ActiveRecord::Migration[7.0]
  def change
    change_column_default :comments, :status, from: nil, to: 0

    # Facultatif : Mettre à jour les anciens enregistrements
    reversible do |dir|
      dir.up do
        # Si certains anciens commentaires étaient "pending" (0), maintenant ça devient "rejected"
        Comment.where(status: 0).update_all(status: 0)
      end
    end
  end
end

