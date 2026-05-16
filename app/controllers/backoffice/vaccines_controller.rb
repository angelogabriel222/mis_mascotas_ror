module Backoffice
  class VaccinesController < BaseController
    before_action :set_vaccine, only: [ :edit, :update, :destroy ]

    def index
      scope = Vaccine.includes(:animal_type).order(:name)
      scope = scope.where(animal_type_id: params[:animal_type_id]) if params[:animal_type_id].present?
      @pagy, @vaccines = paginate(scope)
    end

    def new
      @vaccine = Vaccine.new
    end

    def create
      @vaccine = Vaccine.new(vaccine_params)

      if @vaccine.save
        redirect_to admin_vaccines_path, notice: "Vacuna creada exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @vaccine.update(vaccine_params)
        redirect_to admin_vaccines_path, notice: "Vacuna actualizada exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @vaccine.destroy
      redirect_to admin_vaccines_path, notice: "Vacuna eliminada exitosamente."
    end

    private

    def set_vaccine
      @vaccine = Vaccine.find(params[:id])
    end

    def vaccine_params
      params.require(:vaccine).permit(:name, :description, :recommended_age_months, :animal_type_id)
    end
  end
end
