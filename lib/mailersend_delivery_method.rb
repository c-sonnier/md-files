require "mailersend-ruby"

class MailersendDeliveryMethod
  attr_accessor :settings

  def initialize(settings = {})
    @settings = settings
  end

  def deliver!(mail)
    ms_email = Mailersend::Email.new

    # Add recipients (To)
    mail.to.each do |email|
      ms_email.add_recipients("email" => email)
    end

    # Add CC recipients if present
    if mail.cc.present?
      mail.cc.each do |email|
        ms_email.add_cc("email" => email)
      end
    end

    # Add BCC recipients if present
    if mail.bcc.present?
      mail.bcc.each do |email|
        ms_email.add_bcc("email" => email)
      end
    end

    # Add from address
    from_email = mail.from.is_a?(Array) ? mail.from.first : mail.from
    from_name = mail[:from]&.display_names&.first
    ms_email.add_from("email" => from_email, "name" => from_name || "")

    # Add reply-to if present
    if mail.reply_to.present?
      reply_to_email = mail.reply_to.is_a?(Array) ? mail.reply_to.first : mail.reply_to
      ms_email.add_reply_to("email" => reply_to_email)
    end

    # Add subject
    ms_email.add_subject(mail.subject)

    # Add body content
    if mail.multipart?
      mail.parts.each do |part|
        if part.content_type.start_with?("text/plain")
          ms_email.add_text(part.body.to_s)
        elsif part.content_type.start_with?("text/html")
          ms_email.add_html(part.body.to_s)
        end
      end
    else
      if mail.content_type&.start_with?("text/html")
        ms_email.add_html(mail.body.to_s)
      else
        ms_email.add_text(mail.body.to_s)
      end
    end

    # Send the email
    ms_email.send
  end
end

# Register the delivery method with ActionMailer
ActionMailer::Base.add_delivery_method :mailersend, MailersendDeliveryMethod
