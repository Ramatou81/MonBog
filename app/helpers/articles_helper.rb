
module ArticlesHelper
  def article_link_path(article)
    if current_user.admin?
      admin_article_path(article.secure_id)
    else
      redacteur_article_path(article.secure_id)
    end
  end

  def edit_article_link_path(article)
    if current_user.admin?
      edit_admin_article_path(article.secure_id)
    else
      edit_redacteur_article_path(article.secure_id)
    end
  end
end
