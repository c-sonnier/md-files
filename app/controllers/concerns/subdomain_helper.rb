module SubdomainHelper
  extend ActiveSupport::Concern

  included do
    helper_method :current_category, :on_subdomain?, :subdomain_url_for, :main_domain_url
  end

  private

  def current_category
    @current_category ||= Category.find_by(slug: request.subdomain) if on_subdomain?
  end

  def on_subdomain?
    subdomain = request.subdomain
    subdomain.present? && subdomain != "www"
  end

  def subdomain_url_for(category, path = "/")
    if Rails.env.development?
      "http://#{category.slug}.lvh.me:3000#{path}"
    else
      "https://#{category.slug}.#{request.domain}#{path}"
    end
  end

  def main_domain_url(path = "/")
    if Rails.env.development?
      "http://lvh.me:3000#{path}"
    else
      "https://#{request.domain}#{path}"
    end
  end
end
