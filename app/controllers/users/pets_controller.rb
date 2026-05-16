module Users
  class PetsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_pet, only: [ :show, :edit, :update, :destroy ]

    def index
      @pagy, @pets = paginate(current_user.pets.includes(:animal_type, :breed).order(created_at: :desc))
    end

    def show
      @pet_vaccines = @pet.pet_vaccines.includes(:vaccine).order(created_at: :desc)
      @pet_photos = @pet.pet_photos.includes(image_attachment: :blob).order(created_at: :desc)
    end

    def new
      @pet = current_user.pets.new
    end

    def create
      @pet = current_user.pets.new(pet_params)

      if @pet.save
        handle_photo_uploads
        redirect_to users_pet_path(@pet), notice: "Mascota registrada exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @pet.update(pet_params)
        handle_photo_uploads
        redirect_to users_pet_path(@pet), notice: "Mascota actualizada exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @pet.destroy
      redirect_to users_pets_path, notice: "Mascota eliminada exitosamente."
    end

    private

    def set_pet
      @pet = current_user.pets.find(params[:id])
    end

    def pet_params
      params.require(:pet).permit(:name, :birth_date, :weight, :color, :description, :animal_type_id, :breed_id, :status)
    end

    def handle_photo_uploads
      return unless params[:pet][:images]

      params[:pet][:images].each do |image|
        @pet.pet_photos.create(image: image)
      end
    end
  end
end
