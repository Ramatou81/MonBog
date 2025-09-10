module ApplicationHelper
  def nav_link_to(name, path, icon)
    tag.a href: path, class: "flex items-center px-6 py-3 text-white hover:bg-purple-700 hover:scale-105 transition-all duration-200 ease-in-out rounded-xl shadow-md hover:shadow-2xl" do
      image_tag("https://cdn.jsdelivr.net/npm/heroicons@1.0.6/outline/#{icon}.svg", class: "h-6 w-6 mr-3") + name
    end
  end

  def stat_card(label, value, icon, color)
    tag.div class: "bg-white shadow-lg rounded-xl p-5 flex items-center justify-between transition-transform hover:scale-105 hover:shadow-xl" do
      icon_tag = content_tag(:div, class: "flex-shrink-0 bg-#{color}-100 text-#{color}-600 rounded-full p-4") do
        image_tag("https://cdn.jsdelivr.net/npm/heroicons@1.0.6/outline/#{icon}.svg", class: "h-8 w-8")
      end
      content = content_tag(:div, class: "ml-4 text-right") do
        content_tag(:dt, label, class: "text-sm font-medium text-gray-500") +
        content_tag(:dd, value, class: "text-xl font-semibold text-gray-900")
      end
      icon_tag + content
    end
  end
end


