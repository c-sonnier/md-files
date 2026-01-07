module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :set_current_session
    helper_method :current_user, :signed_in?
  end

  private

  def set_current_session
    if (token = cookies.signed[:session_token])
      Current.session = Session.active.find_by(token: token)
    end
  end

  def current_user
    Current.user
  end

  def signed_in?
    current_user.present?
  end

  def require_authentication
    unless signed_in?
      store_location
      redirect_to new_session_path, alert: "Please sign in to continue."
    end
  end

  def require_admin
    unless current_user&.admin?
      redirect_to root_path, alert: "You don't have permission to access that page."
    end
  end

  def store_location
    session[:return_to] = request.fullpath if request.get?
  end

  def stored_location_or(default)
    session.delete(:return_to) || default
  end

  def sign_in(user, request:)
    session = user.sessions.create!(
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
    Current.session = session
    cookies.signed.permanent[:session_token] = {
      value: session.token,
      httponly: true,
      same_site: :lax,
      domain: cookie_domain
    }
    session
  end

  def sign_out
    Current.session&.destroy
    cookies.delete(:session_token, domain: cookie_domain)
    Current.session = nil
  end

  def cookie_domain
    Rails.env.development? ? ".lvh.me" : ".#{request.domain}"
  end
end
