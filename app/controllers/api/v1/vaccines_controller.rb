module Api
  module V1
    class VaccinesController < BaseController
      def index
        vaccines = Vaccine.includes(:animal_type).order(:name)
        render json: VaccineSerializer.new(vaccines, include: [ :animal_type ]).serializable_hash
      end
    end
  end
end
