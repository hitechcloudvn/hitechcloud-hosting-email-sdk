<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Hosting & Email SDK: Web hosting, mail gateway and SSL certificates of HiTechCloud from 11 languages"></p>

# HiTechCloud Hosting & Email SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for V-Hosting, HiTechCloud mail services and SSL certificates in the User API. For agencies and administrators who look after many websites and mail domains. You need a my.hitechcloud.vn account with a personal access token.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-hosting-email-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-hosting-email-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="Hosting, mail and certificates: Order SSL; CSR and validation; Hosting service; Mail gateway; 11 generated clients; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Generate a CSR → Order → Validate → Download"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/email-server](https://hitechcloud.vn/email-server), [/google-workspace](https://hitechcloud.vn/google-workspace), [/hitechmail](https://hitechcloud.vn/hitechmail), [/ssl-certificates](https://hitechcloud.vn/ssl-certificates), [/v-hosting](https://hitechcloud.vn/v-hosting), [/vmail](https://hitechcloud.vn/vmail) |
| Laravel package | [hitechcloudvn/hitechcloud-hosting-email-laravel](https://github.com/hitechcloudvn/hitechcloud-hosting-email-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/releases/download/v0.3.0/hitechcloud-hosting-email-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-hosting-email @ git+https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/hosting-email-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/hosting-email-sdk)) |
| Java 17+ | download `hitechcloud-hosting-email-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-hosting-email:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.HostingEmail.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.HostingEmail` once published) |
| Ruby 3.1+ | `gem "hitechcloud-hosting-email", git: "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-hosting-email` ([crates.io](https://crates.io/crates/hitechcloud-hosting-email)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-hosting-email-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk.git", from: "0.3.0")`, product `HiTechCloudHostingEmail` |
| Dart 3.3+ / Flutter | `hitechcloud_hosting_email: {git: {url: https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_hosting_email` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { HostingEmail } from "hitechcloud-hosting-email";

const client = new HostingEmail({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.sslCertificates.certificate();
```

**Python**

```python
from hitechcloud_hosting_email import HostingEmail

client = HostingEmail()  # reads HITECHCLOUD_* from the environment
result = client.ssl_certificates.certificate()
```

**Go**

```go
client, err := hostingemail.NewClient(hostingemail.Options{}) // reads HITECHCLOUD_*
result, err := client.SslCertificates.Certificate(ctx)
```

**Kotlin**

```kotlin
val client = HostingEmail() // reads HITECHCLOUD_*
val result = client.sslCertificates.certificate() // suspend
```

**Swift**

```swift
let client = try HostingEmail() // reads HITECHCLOUD_*
let result = try await client.sslCertificates.certificate()
```

**Dart / Flutter**

```dart
final client = HostingEmail(); // reads HITECHCLOUD_*
final result = await client.sslCertificates.certificate();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new HostingEmail({ baseUrl: "ote" })` |
| Python | `HostingEmail(base_url="ote")` |
| Go | `hostingemail.NewClient(hostingemail.Options{BaseURL: "ote"})` |
| PHP | `new HostingEmailClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new HostingEmailClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudHostingEmail::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `HostingEmail(ClientOptions(baseUrl = "ote"))` |
| Swift | `HostingEmail(options: ClientOptions(baseURL: "ote"))` |
| Dart | `HostingEmail(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `v-hosting` | [V-Hosting](https://hitechcloud.vn/v-hosting) | `v---hosting`, `40-nvme-hosting` |
| `hitechmail` | [HiTechMail](https://hitechcloud.vn/hitechmail) | `hitechmail` |
| `vmail` | [vMail](https://hitechcloud.vn/vmail) | `vmail---email-t-n-mi-n-gi--r-` |
| `email-server` | [Email Server](https://hitechcloud.vn/email-server) | `email-server` |
| `google-workspace` | [Google Workspace](https://hitechcloud.vn/google-workspace) | `google-workspace` |
| `ssl-certificates` | [SSL Certificates](https://hitechcloud.vn/ssl-certificates) | `sectigo-ssl`, `digicert-ssl`, `globalsign-ssl-certifcates`, `code-signing-certificate`, `ssl` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `sslCertificates` | GET | `/certificate` | List SSL Certificates |
| `sslCertificates` | GET | `/certificate/{id}` | Certificate details |
| `sslCertificates` | GET | `/certificate/{id}/crt` | Download certificate |
| `sslCertificates` | GET | `/certificate/order` | List available certificates |
| `sslCertificates` | POST | `/certificate/order` | Order new certificates **(real, billable or irreversible)** |
| `sslCertificates` | GET | `/certificate/order/{product_id}/software` | List server software for certificates |
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `hostingServices` | GET | `/service/{id}/reinstall` | Reinstall details |
| `hostingServices` | POST | `/service/{id}/reinstall` | Reinstall Server **(real, billable or irreversible)** |
| `hostingServices` | GET | `/service/{id}/status` | Server Power status |
| `hostingServices` | POST | `/service/{id}/reset` | Reset Server **(real, billable or irreversible)** |
| `hostingServices` | GET | `/service/{id}/bandwidth` | Server Bandwidth |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/status` | Certificate Status |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/dcv-methods` | Supported DCV Methods |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/certificate` | Download Certificate |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/status` | Certificate Status |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/dcv-methods` | Supported DCV Methods |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/certificate` | Download Certificate |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/auth-info` | Validation Details |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/dcv-status` | DCV Status |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/change-dcv-method` | Change DCV Method |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/resend-approver-email` | Resend Approver Email |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/csr` | Decode CSR |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/generate-csr` | Generate CSR |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/status` | Certificate Status |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/dcv-methods` | Supported DCV Methods |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/certificate` | Download Certificate |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/status` | Certificate Status |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/dcv-methods` | Supported DCV Methods |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/certificate` | Download Certificate |
| `hiTechCloudPmg` | GET | `/service/{id}/htcpmg/config` | Mail filtering configuration |
| `hiTechCloudPmg` | POST | `/service/{id}/htcpmg/domains` | Add a domain |
| `hiTechCloudPmg` | POST | `/service/{id}/htcpmg/transport` | Set target mail server |
| `hiTechCloudPmg` | GET | `/service/{id}/htcpmg/stats` | Mail statistics |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
