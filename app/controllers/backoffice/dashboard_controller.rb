module Backoffice
  class DashboardController < BaseController
    def index
      @total_users = User.count
      @total_pets = Pet.count
      @total_admins = Admin.count
      @pets_by_type = AnimalType.left_joins(:pets).group(:name).count
      @recent_users = User.order(created_at: :desc).limit(5)
      @recent_pets = Pet.order(created_at: :desc).limit(5)
    end
  end
end
