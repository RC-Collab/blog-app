module Admin
  class UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!
    before_action :set_user, only: [:update, :destroy]

    def index
      @users = User.order(created_at: :desc)
    end

    def update
      @user.update!(admin: ActiveModel::Type::Boolean.new.cast(params[:admin]))
      redirect_to admin_users_path, notice: "User updated."
    end

    def destroy
      if @user == current_user
        redirect_to admin_users_path, alert: "You cannot delete your own account."
      else
        @user.destroy
        redirect_to admin_users_path, notice: "User deleted."
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end
  end
end
