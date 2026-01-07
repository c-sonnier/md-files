class SessionsController < ApplicationController
  before_action :redirect_if_signed_in, only: [:new, :create]

  def new
    if params[:return_to].present?
      session[:return_to] = params[:return_to]
    end

    if params[:reason] == "star"
      flash.now[:alert] = "You must be signed in to star a file."
    end
  end

  def create
    email = params[:email].to_s.strip.downcase

    if email.present? && email.match?(URI::MailTo::EMAIL_REGEXP)
      sign_in_token = SignInToken.create!(email: email)
      AuthMailer.magic_link(sign_in_token).deliver_later

      redirect_to new_session_path, notice: "Check your email for a sign-in link."
    else
      redirect_to new_session_path, alert: "Please enter a valid email address."
    end
  end

  def verify
    sign_in_token = SignInToken.find_valid(params[:token])

    if sign_in_token
      user = find_or_create_user_with_retry(sign_in_token.email)

      sign_in(user, request: request)
      sign_in_token.destroy

      redirect_to stored_location_or(root_path), notice: "Signed in successfully."
    else
      redirect_to new_session_path, alert: "Invalid or expired sign-in link. Please try again."
    end
  end

  def destroy
    sign_out
    redirect_to root_path, notice: "Signed out successfully."
  end

  private

  def redirect_if_signed_in
    redirect_to root_path if signed_in?
  end

  def find_or_create_user_with_retry(email, attempts: 3)
    attempts.times do
      user = User.find_or_create_by!(email: email) do |u|
        u.username = generate_username(email)
      end
      return user
    rescue ActiveRecord::RecordNotUnique
      # Username collision due to race condition, retry with new username
    end

    # Final attempt without rescue - let it raise if still failing
    User.find_or_create_by!(email: email) do |u|
      u.username = generate_username(email)
    end
  end

  def generate_username(email)
    base = email.split("@").first.gsub(/[^a-zA-Z0-9_]/, "_")[0, 20]
    username = base

    counter = 1
    while User.exists?(username: username)
      username = "#{base}#{counter}"
      counter += 1
    end

    username
  end
end
