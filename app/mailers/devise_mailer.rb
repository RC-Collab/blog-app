class DeviseMailer < Devise::Mailer
  default from: 'rchy998877@gmail.com'

  def reset_password_instructions(record, token, opts = {})
    @token = token
    @resource = record
    super
  end
end
