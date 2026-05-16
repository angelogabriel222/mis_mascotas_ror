module Api
  module V1
    class AnimalTypesController < BaseController
      def breeds
        animal_type = AnimalType.find(params[:id])
        render json: animal_type.breeds.select(:id, :name)
      end
    end
  end
end
