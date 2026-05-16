module Backoffice
  class BreedsController < BaseController
    before_action :set_breed, only: [ :edit, :update, :destroy ]

    def index
      scope = Breed.includes(:animal_type).order("animal_types.name, breeds.name")
      scope = scope.where(animal_type_id: params[:animal_type_id]) if params[:animal_type_id].present?
      @pagy, @breeds = paginate(scope)
    end

    def new
      @breed = Breed.new
    end

    def create
      @breed = Breed.new(breed_params)

      if @breed.save
        redirect_to admin_breeds_path, notice: "Raza creada exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @breed.update(breed_params)
        redirect_to admin_breeds_path, notice: "Raza actualizada exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @breed.destroy
      redirect_to admin_breeds_path, notice: "Raza eliminada exitosamente."
    end

    private

    def set_breed
      @breed = Breed.find(params[:id])
    end

    def breed_params
      params.require(:breed).permit(:name, :animal_type_id, :description)
    end
  end
end
