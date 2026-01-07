require "mailersend-ruby"

class MailersendDeliveryMethod
  attr_accessor :settings

  def initialize(settings = {})
    @settings = settings
  end

  def deliver!(mail)
    ms_email = Mailersend::Email.new

    mail.to.each { |email| ms_email.add_recipients("email" => email) }

    from_email = mail.from.is_a?(Array) ? mail.from.first : mail.from
    from_name = mail[:from]&.display_names&.first
    ms_email.add_from("email" => from_email, "name" => from_name || "")
    ms_email.add_subject(mail.subject)

    if mail.multipart?
      mail.parts.each do |part|
        ms_email.add_text(part.body.to_s) if part.content_type.start_with?("text/plain")
        ms_email.add_html(part.body.to_s) if part.content_type.start_with?("text/html")
      end
    elsif mail.content_type&.start_with?("text/html")
      ms_email.add_html(mail.body.to_s)
    else
      ms_email.add_text(mail.body.to_s)
    end

    ms_email.send
  end
end

# Register the delivery method with ActionMailer
ActionMailer::Base.add_delivery_method :mailersend, MailersendDeliveryMethod
