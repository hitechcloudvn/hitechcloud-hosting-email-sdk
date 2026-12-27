# hitechcloud-hosting-email (Ruby)

Official Ruby SDK for HiTechCloud Hosting & Email. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-hosting-email", git: "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/hosting_email"

client = HiTechCloudHostingEmail::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudHostingEmail::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
