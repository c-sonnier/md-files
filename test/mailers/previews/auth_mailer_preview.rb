class AuthMailerPreview < ActionMailer::Preview
  def magic_link
    # Create a mock sign-in token for preview purposes
    sign_in_token = SignInToken.new(
      email: "user@example.com",
      token: "preview_token_abc123",
      expires_at: 15.minutes.from_now
    )

    AuthMailer.magic_link(sign_in_token)
  end
end
