# helpers/comments_helper.rb
module CommentsHelper
  def badge_class_for_status(status)
    case status
    when 'accepted' then 'bg-green-500'
    when 'rejected' then 'bg-red-500'
    when 'archived' then 'bg-gray-500'
    else 'bg-yellow-500'
    end
  end
end
