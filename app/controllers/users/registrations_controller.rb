# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Signed up.',
        user: {id: resource.id, email: resource.email},
        token: current_token
      }, status: :ok
    else
      render json: {errors: resource.errors.full_messages},
        status: :unprocessable_entity
    end
  end

  def current_token
    request.env['warden-jwt_auth.token']
  end
end
