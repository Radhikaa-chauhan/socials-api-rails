class UsersController < ApplicationController
  skip_before_action :authenticate, only: [ :create ]
  def index
    users = User.all
    render json: users
  end

  def show
    user = User.find(params[:id])
    render json: user
  end

  def create
    user = User.new(user_params)
    if user.save
      render json: { message: "User created successfully", user: user }, status: :created
    else
      render json: { errors: user.errors }, status: :unprocessable_entity
    end
  end

  def index
    render json: { users: User.all.map(&:as_json) }
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :first_name, :last_name, :username)
  end
end
