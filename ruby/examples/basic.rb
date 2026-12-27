# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/hosting_email"

client = HiTechCloudHostingEmail::Client.new
begin
  puts client.ssl_certificates.certificate.inspect
rescue HiTechCloudHostingEmail::Error => e
  warn "#{e.class}: #{e.message}"
end
