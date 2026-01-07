# Configure MailerSend for transactional emails
# Set MAILERSEND_API_TOKEN environment variable in production

require_relative "../../lib/mailersend_delivery_method"

if ENV["MAILERSEND_API_TOKEN"].present?
  Mailersend::Client.new(ENV["MAILERSEND_API_TOKEN"])
end
