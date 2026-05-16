module Backoffice
  class AdminsController < BaseController
    before_action :set_admin, only: [ :show, :edit, :update, :destroy ]
    before_action :authorize_super_admin, only: [ :new, :create ]

    def index
      @pagy, @admins = paginate(Admin.order(created_at: :desc))
    end

    def show
    end

    def new
      @admin = Admin.new
    end

    def create
      @admin = Admin.new(admin_params)

      if @admin.save
        redirect_to admin_admins_path, notice: "Administrador creado exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @admin.update(admin_params)
        redirect_to admin_admins_path, notice: "Administrador actualizado exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @admin.destroy
      redirect_to admin_admins_path, notice: "Administrador eliminado exitosamente."
    end

    private

    def set_admin
      @admin = Admin.find(params[:id])
    end

    def admin_params
      params.require(:admin).permit(:first_name, :last_name, :email, :password, :password_confirmation, :super_admin, :status)
    end

    def authorize_super_admin
      redirect_to admin_dashboard_path, alert: "No tienes permiso para realizar esta acción." unless current_admin.super_admin?
    end
  end
end
