class AuthMailer < ApplicationMailer
  def magic_link(sign_in_token)
    @sign_in_token = sign_in_token
    @magic_link_url = verify_session_url(token: sign_in_token.token)

    mail(
      to: sign_in_token.email,
      subject: "Sign in to md-files.com"
    )
  end
end
