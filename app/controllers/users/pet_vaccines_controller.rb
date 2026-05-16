module Users
  class PetVaccinesController < ApplicationController
    before_action :authenticate_user!
    before_action :set_pet
    before_action :set_pet_vaccine, only: [ :update, :destroy ]

    def create
      @pet_vaccine = @pet.pet_vaccines.new(pet_vaccine_params)

      if @pet_vaccine.save
        redirect_to users_pet_path(@pet), notice: "Vacuna registrada exitosamente."
      else
        redirect_to users_pet_path(@pet), alert: "Error al registrar la vacuna."
      end
    end

    def update
      if @pet_vaccine.update(pet_vaccine_params)
        redirect_to users_pet_path(@pet), notice: "Vacuna actualizada exitosamente."
      else
        redirect_to users_pet_path(@pet), alert: "Error al actualizar la vacuna."
      end
    end

    def destroy
      @pet_vaccine.destroy
      redirect_to users_pet_path(@pet), notice: "Vacuna eliminada exitosamente."
    end

    private

    def set_pet
      @pet = current_user.pets.find(params[:pet_id])
    end

    def set_pet_vaccine
      @pet_vaccine = @pet.pet_vaccines.find(params[:id])
    end

    def pet_vaccine_params
      params.require(:pet_vaccine).permit(:vaccine_id, :administered_date, :next_dose_date, :veterinarian_name, :notes)
    end
  end
end
