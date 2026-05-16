class ApplicationController < ActionController::Base
  include Pundit::Authorization

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def paginate(scope, per_page: 20)
    page = (params[:page] || 1).to_i
    offset = (page - 1) * per_page
    total = scope.count
    pages = (total.to_f / per_page).ceil
    pages = 1 if pages.zero?

    pagy = OpenStruct.new(
      page: page,
      pages: pages,
      prev: page > 1 ? page - 1 : nil,
      next: page < pages ? page + 1 : nil,
      count: total
    )

    [pagy, scope.limit(per_page).offset(offset)]
  end

  def user_not_authorized
    flash[:alert] = "No estás autorizado para realizar esta acción."
    redirect_to(request.referer || root_path)
  end
end
