# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
  render json: {
    message: 'Logged in.',
    user: {id: resource.id, email: resource.email },
    token: current_token
  }, status: :ok

  end

  def respond_to_on_destroy
    head :ok
  end

  def current_token
    request.env['warden-jwt_auth.token']
  end
end
