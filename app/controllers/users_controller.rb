class UsersController < ApplicationController
  before_action :set_user
  before_action :require_authentication, only: [:edit, :update]
  before_action :authorize_user, only: [:edit, :update]

  def show
    @md_files = @user.md_files.includes(:category, :tags).order(created_at: :desc).limit(20)
    preload_user_stars(@md_files)
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to user_path(@user.username), notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find_by!(username: params[:username])
  end

  def authorize_user
    unless @user == current_user
      redirect_to user_path(@user.username), alert: "You can only edit your own profile."
    end
  end

  def user_params
    params.require(:user).permit(:username, :bio, :x_handle)
  end
end
