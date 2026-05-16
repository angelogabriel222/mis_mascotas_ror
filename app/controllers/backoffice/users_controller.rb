module Backoffice
  class UsersController < BaseController
    before_action :set_user, only: [ :show, :edit, :update, :destroy ]

    def index
      @q = params[:q]
      scope = User.order(created_at: :desc)
      scope = scope.search_by_name_or_email(@q) if @q.present?
      @pagy, @users = paginate(scope)
    end

    def show
    end

    def edit
    end

    def update
      if @user.update(user_params)
        redirect_to admin_users_path, notice: "Usuario actualizado exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @user.destroy
      redirect_to admin_users_path, notice: "Usuario eliminado exitosamente."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:first_name, :last_name, :email, :phone, :residence_id, :status)
    end
  end
end
