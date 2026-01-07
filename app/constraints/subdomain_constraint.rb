class SubdomainConstraint
  def self.matches?(request)
    subdomain = request.subdomain
    subdomain.present? && subdomain != "www" && Category.exists?(slug: subdomain)
  end
end

class MainDomainConstraint
  def self.matches?(request)
    subdomain = request.subdomain
    subdomain.blank? || subdomain == "www"
  end
end
