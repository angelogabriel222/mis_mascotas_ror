module Users
  class DashboardController < ApplicationController
    before_action :authenticate_user!

    def index
      @pets = current_user.pets.active.includes(:animal_type, :breed).order(created_at: :desc).limit(4)
      @upcoming_vaccines = PetVaccine.joins(:pet)
                                       .where(pets: { user_id: current_user.id })
                                       .upcoming
                                       .order(:next_dose_date)
                                       .limit(5)
    end
  end
end
