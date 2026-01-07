# Configure subdomain handling
Rails.application.config.action_dispatch.tld_length = ENV.fetch("TLD_LENGTH", 1).to_i

# For development with lvh.me, set TLD_LENGTH=1
# For production with md-files.com, set TLD_LENGTH=1
