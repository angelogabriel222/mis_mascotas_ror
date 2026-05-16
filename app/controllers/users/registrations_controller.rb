module Users
  class RegistrationsController < Devise::RegistrationsController
    layout "auth"

    private

    def sign_up_params
      params.require(:user).permit(:first_name, :last_name, :email, :phone, :password, :password_confirmation, :residence_id)
    end

    def account_update_params
      params.require(:user).permit(:first_name, :last_name, :email, :phone, :password, :password_confirmation, :current_password, :residence_id)
    end
  end
end
