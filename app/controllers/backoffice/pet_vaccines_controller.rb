module Backoffice
  class PetVaccinesController < BaseController
    before_action :set_pet_vaccine, only: [ :edit, :update, :destroy ]

    def index
      @pagy, @pet_vaccines = paginate(PetVaccine.includes(:pet, :vaccine).order(created_at: :desc))
    end

    def edit
    end

    def update
      if @pet_vaccine.update(pet_vaccine_params)
        redirect_to admin_pet_vaccines_path, notice: "Registro de vacuna actualizado exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @pet_vaccine.destroy
      redirect_to admin_pet_vaccines_path, notice: "Registro de vacuna eliminado exitosamente."
    end

    private

    def set_pet_vaccine
      @pet_vaccine = PetVaccine.find(params[:id])
    end

    def pet_vaccine_params
      params.require(:pet_vaccine).permit(:administered_date, :next_dose_date, :veterinarian_name, :notes, :status)
    end
  end
end
