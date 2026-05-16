module Backoffice
  class ResidencesController < BaseController
    before_action :set_residence, only: [ :edit, :update, :destroy ]

    def index
      @pagy, @residences = paginate(Residence.order(:name))
    end

    def new
      @residence = Residence.new
    end

    def create
      @residence = Residence.new(residence_params)

      if @residence.save
        redirect_to admin_residences_path, notice: "Residencia creada exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @residence.update(residence_params)
        redirect_to admin_residences_path, notice: "Residencia actualizada exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @residence.destroy
      redirect_to admin_residences_path, notice: "Residencia eliminada exitosamente."
    end

    private

    def set_residence
      @residence = Residence.find(params[:id])
    end

    def residence_params
      params.require(:residence).permit(:name, :description)
    end
  end
end
