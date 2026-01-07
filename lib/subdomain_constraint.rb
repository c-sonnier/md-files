class SubdomainConstraint
  def matches?(request)
    subdomain = request.subdomain
    subdomain.present? && subdomain != "www"
  end
end
