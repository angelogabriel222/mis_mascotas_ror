module Backoffice
  class AnimalTypesController < BaseController
    before_action :set_animal_type, only: [ :edit, :update, :destroy ]

    def index
      @pagy, @animal_types = paginate(AnimalType.order(:name))
    end

    def new
      @animal_type = AnimalType.new
    end

    def create
      @animal_type = AnimalType.new(animal_type_params)

      if @animal_type.save
        redirect_to admin_animal_types_path, notice: "Tipo de animal creado exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @animal_type.update(animal_type_params)
        redirect_to admin_animal_types_path, notice: "Tipo de animal actualizado exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @animal_type.destroy
      redirect_to admin_animal_types_path, notice: "Tipo de animal eliminado exitosamente."
    end

    private

    def set_animal_type
      @animal_type = AnimalType.find(params[:id])
    end

    def animal_type_params
      params.require(:animal_type).permit(:name, :icon)
    end
  end
end
