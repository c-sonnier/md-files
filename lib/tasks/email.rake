namespace :email do
  desc "Test MailerSend email delivery"
  task :test, [:email] => :environment do |_t, args|
    email = args[:email] || ENV["TEST_EMAIL"]

    if email.blank?
      puts "Usage: bin/rails email:test[your@email.com]"
      puts "   or: TEST_EMAIL=your@email.com bin/rails email:test"
      exit 1
    end

    puts "Testing email delivery to: #{email}"
    puts "Using delivery method: #{ActionMailer::Base.delivery_method}"

    # Create a temporary sign-in token for testing
    sign_in_token = SignInToken.create!(email: email)

    begin
      mail = AuthMailer.magic_link(sign_in_token)
      mail.deliver_now

      puts "Email sent successfully!"
      puts "Check your inbox at: #{email}"
    rescue => e
      puts "Error sending email: #{e.message}"
      puts e.backtrace.first(5).join("\n")
      exit 1
    ensure
      # Clean up the test token
      sign_in_token.destroy
    end
  end
end
