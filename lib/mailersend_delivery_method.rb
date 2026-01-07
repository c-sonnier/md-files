require "net/http"
require "uri"
require "json"

class MailersendDeliveryMethod
  MAILERSEND_API_URL = "https://api.mailersend.com/v1/email"

  attr_accessor :settings

  def initialize(settings = {})
    @settings = settings
  end

  def deliver!(mail)
    payload = build_payload(mail)

    uri = URI.parse(MAILERSEND_API_URL)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    # Configure SSL to skip CRL verification (OpenSSL 3.x strict mode issue)
    # This still verifies the certificate chain, just skips CRL checks
    http.verify_mode = OpenSSL::SSL::VERIFY_PEER
    store = OpenSSL::X509::Store.new
    store.set_default_paths
    # Don't set CRL check flags - use defaults without CRL
    http.cert_store = store

    request = Net::HTTP::Post.new(uri.request_uri)
    request["Authorization"] = "Bearer #{ENV['MAILERSEND_API_TOKEN']}"
    request["Content-Type"] = "application/json"
    request.body = payload.to_json

    response = http.request(request)

    unless response.is_a?(Net::HTTPSuccess) || response.code == "202"
      raise "MailerSend API error: #{response.code} - #{response.body}"
    end

    response
  end

  private

  def build_payload(mail)
    from_email = mail.from.is_a?(Array) ? mail.from.first : mail.from
    from_name = mail[:from]&.display_names&.first || ""

    payload = {
      from: { email: from_email, name: from_name },
      to: mail.to.map { |email| { email: email } },
      subject: mail.subject
    }

    if mail.multipart?
      mail.parts.each do |part|
        payload[:text] = part.body.to_s if part.content_type.start_with?("text/plain")
        payload[:html] = part.body.to_s if part.content_type.start_with?("text/html")
      end
    elsif mail.content_type&.start_with?("text/html")
      payload[:html] = mail.body.to_s
    else
      payload[:text] = mail.body.to_s
    end

    payload
  end
end

# Register the delivery method with ActionMailer
ActionMailer::Base.add_delivery_method :mailersend, MailersendDeliveryMethod
