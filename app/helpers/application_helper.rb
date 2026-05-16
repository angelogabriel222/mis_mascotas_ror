module ApplicationHelper
  def custom_pagination(pagy)
    return unless pagy.pages > 1

    content_tag(:nav, class: "flex items-center justify-between") do
      safe_join([
        link_to_if(pagy.prev, "← Anterior", "?page=#{pagy.prev}", class: "px-3 py-1 rounded bg-gray-200 dark:bg-gray-700 text-gray-700 dark:text-gray-300 hover:bg-gray-300 dark:hover:bg-gray-600") do
          content_tag(:span, "← Anterior", class: "px-3 py-1 rounded bg-gray-100 dark:bg-gray-800 text-gray-400 cursor-not-allowed")
        end,
        content_tag(:span, "Página #{pagy.page} de #{pagy.pages}", class: "text-sm text-gray-600 dark:text-gray-400"),
        link_to_if(pagy.next, "Siguiente →", "?page=#{pagy.next}", class: "px-3 py-1 rounded bg-gray-200 dark:bg-gray-700 text-gray-700 dark:text-gray-300 hover:bg-gray-300 dark:hover:bg-gray-600") do
          content_tag(:span, "Siguiente →", class: "px-3 py-1 rounded bg-gray-100 dark:bg-gray-800 text-gray-400 cursor-not-allowed")
        end
      ])
    end
  end

  def aasm_state_badge(state)
    color_classes = {
      "active" => "bg-green-100 text-green-800 dark:bg-green-900/30 dark:text-green-200",
      "inactive" => "bg-gray-100 text-gray-800 dark:bg-gray-700 dark:text-gray-200",
      "pending" => "bg-yellow-100 text-yellow-800 dark:bg-yellow-900/30 dark:text-yellow-200",
      "administered" => "bg-blue-100 text-blue-800 dark:bg-blue-900/30 dark:text-blue-200",
      "overdue" => "bg-red-100 text-red-800 dark:bg-red-900/30 dark:text-red-200",
      "deceased" => "bg-gray-100 text-gray-800 dark:bg-gray-700 dark:text-gray-200",
      "lost" => "bg-orange-100 text-orange-800 dark:bg-orange-900/30 dark:text-orange-200",
      "adopted" => "bg-purple-100 text-purple-800 dark:bg-purple-900/30 dark:text-purple-200"
    }

    classes = color_classes[state.to_s] || "bg-gray-100 text-gray-800"
    content_tag(:span, state.to_s.humanize, class: "px-2 py-1 rounded-full text-xs font-medium #{classes}")
  end
end
