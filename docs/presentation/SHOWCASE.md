<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Hosting & Email SDK"></p>

# HiTechCloud Hosting & Email SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Web hosting, mail gateway and SSL certificates of HiTechCloud from 11 languages.

Download: [PowerPoint](hitechcloud-hosting-email-sdk-en.pptx) · [PDF](hitechcloud-hosting-email-sdk-en.pdf)

## Three daily chores in one client

| Before | With this project |
| --- | --- |
| Certificates are renewed after the browser warning appears | A script lists certificates and orders the next one in time |
| Mail routing is changed in a separate gateway panel | Filtering, domains and target mail servers are API calls |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## Hosting, mail and certificates

<img src="images/features-en.png" alt="Order SSL; CSR and validation; Hosting service; Mail gateway; 11 generated clients; OTE sandbox">

## Getting a certificate

<img src="images/flow-en.png" alt="Generate a CSR → Order → Validate → Download">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 42 endpoints |
| Endpoint groups: 8 | services, sslCertificates, hostingServices, daouSignSsl, webNicSsl, webNicSslV3 and more |
| hitechcloud-hosting-email-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/hosting-email-sdk
cargo add hitechcloud-hosting-email

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-hosting-email-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Limits and duties

- **Reinstall wipes the hosting.** Reinstall and reset affect the live service: back up first
- **Certificates are paid orders.** Practise the order call on OTE before production
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-hosting-email-sdk-en.pdf)
