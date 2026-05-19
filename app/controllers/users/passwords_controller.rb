module Users
  class PasswordsController < Devise::PasswordsController
    skip_before_action :assert_reset_token_passed, only: :edit

    def create
      email = resource_params[:email]
      user = User.find_by(email: email)

      if user
        begin
          result = user.send_reset_password_instructions
          Rails.logger.info "✓ OTP sent successfully to #{email}, result=#{result.inspect}"
          flash[:notice] = "OTP sent to #{email}. Check your email and enter it below to reset your password."
          redirect_to edit_user_password_path(email: email), allow_other_host: false
        rescue => e
          Rails.logger.error "✗ Failed to send OTP: #{e.class}: #{e.message}"
          flash[:alert] = "Failed to send OTP. Please try again."
          render :new
        end
      else
        flash[:alert] = "Email address not found in our system."
        render :new
      end
    end

    def edit
      self.resource = resource_class.new(email: params[:email])
    end

    def update
      if params[resource_name] && params[resource_name][:otp].present?
        params[resource_name][:reset_password_token] = params[resource_name].delete(:otp)
      end

      self.resource = resource_class.reset_password_by_token(resource_params)
      yield resource if block_given?

      if resource.errors.empty?
        resource.unlock_access! if unlockable?(resource)
        set_flash_message!(:notice, :updated)
        sign_in(resource_name, resource)
        respond_with resource, location: after_resetting_password_path_for(resource)
      else
        respond_with resource, action: :edit
      end
    end

    protected

    def resource_params
      params.require(resource_name).permit(:email, :otp, :password, :password_confirmation, :reset_password_token)
    end
  end
end
