module Backoffice
  class PetsController < BaseController
    before_action :set_pet, only: [ :show, :edit, :update, :destroy ]

    def index
      @q = params[:q]
      scope = Pet.includes(:user, :animal_type, :breed).order(created_at: :desc)
      scope = scope.search_by_name(@q) if @q.present?
      @pagy, @pets = paginate(scope)
    end

    def show
      @pet_vaccines = @pet.pet_vaccines.includes(:vaccine).order(created_at: :desc)
      @pet_photos = @pet.pet_photos.includes(image_attachment: :blob).order(created_at: :desc)
    end

    def edit
    end

    def update
      if @pet.update(pet_params)
        redirect_to admin_pets_path, notice: "Mascota actualizada exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @pet.destroy
      redirect_to admin_pets_path, notice: "Mascota eliminada exitosamente."
    end

    private

    def set_pet
      @pet = Pet.find(params[:id])
    end

    def pet_params
      params.require(:pet).permit(:name, :birth_date, :weight, :color, :description, :animal_type_id, :breed_id, :status)
    end
  end
end
