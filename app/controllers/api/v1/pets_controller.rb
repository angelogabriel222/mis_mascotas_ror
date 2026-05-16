module Api
  module V1
    class PetsController < BaseController
      def index
        pets = current_user.pets.includes(:animal_type, :breed)
        render json: PetSerializer.new(pets, include: [ :animal_type, :breed ]).serializable_hash
      end

      def show
        pet = current_user.pets.find(params[:id])
        render json: PetSerializer.new(pet, include: [ :animal_type, :breed, :pet_vaccines, :pet_photos ]).serializable_hash
      end
    end
  end
end
