module Users
  class PetPhotosController < ApplicationController
    before_action :authenticate_user!
    before_action :set_pet
    before_action :set_pet_photo, only: [ :destroy, :set_primary ]

    def create
      @pet_photo = @pet.pet_photos.new(pet_photo_params)

      if @pet_photo.save
        ProcessPetPhotoJob.perform_later(@pet_photo.id)
        redirect_to users_pet_path(@pet), notice: "Foto subida exitosamente."
      else
        redirect_to users_pet_path(@pet), alert: "Error al subir la foto."
      end
    end

    def destroy
      @pet_photo.destroy
      redirect_to users_pet_path(@pet), notice: "Foto eliminada exitosamente."
    end

    def set_primary
      @pet_photo.update!(is_primary: true)
      redirect_to users_pet_path(@pet), notice: "Foto principal actualizada."
    end

    private

    def set_pet
      @pet = current_user.pets.find(params[:pet_id])
    end

    def set_pet_photo
      @pet_photo = @pet.pet_photos.find(params[:id])
    end

    def pet_photo_params
      params.require(:pet_photo).permit(:image, :caption)
    end
  end
end
