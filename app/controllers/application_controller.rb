class ApplicationController < ActionController::API
  before_action :authenticate

  rescue_from JWT::VerificationError, with: :invalid_token
  rescue_from JWT::DecodeError, with: :decode_error

  private

  def authenticate
    authorization_header = request.headers["Authorization"]

    unless authorization_header
      render json: { error: "No token provided" }, status: :unauthorized
      return
    end

    token = authorization_header.split(" ").last
    decoded_token = JsonWebToken.decode(token)

    if decoded_token
      @current_user = User.find(decoded_token[:user_id])
    else
      render json: { error: "Invalid or expired token" }, status: :unauthorized
    end

  rescue ActiveRecord::RecordNotFound
    render json: { error: "User not found" }, status: :unauthorized
  end

  def invalid_token
    render json: { error: "Invalid token" }, status: :unauthorized
  end

  def decode_error
    render json: { error: "Decode error" }, status: :unauthorized
  end
end
