<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Hosting & Email: Hosting, cổng lọc thư và chứng chỉ SSL của HiTechCloud từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Hosting & Email

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho V-Hosting, dịch vụ email và chứng chỉ SSL trong User API của HiTechCloud. Dành cho agency và quản trị viên trông nhiều website, nhiều tên miền thư. Bạn cần tài khoản my.hitechcloud.vn và token cá nhân.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-hosting-email-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-hosting-email-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Hosting, thư và chứng chỉ: Đặt mua SSL; CSR và xác minh; Dịch vụ hosting; Cổng lọc thư; 11 client sinh tự động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tạo CSR → Đặt mua → Xác minh → Tải về"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/email-server](https://hitechcloud.vn/email-server), [/google-workspace](https://hitechcloud.vn/google-workspace), [/hitechmail](https://hitechcloud.vn/hitechmail), [/ssl-certificates](https://hitechcloud.vn/ssl-certificates), [/v-hosting](https://hitechcloud.vn/v-hosting), [/vmail](https://hitechcloud.vn/vmail) |
| Package Laravel | [hitechcloudvn/hitechcloud-hosting-email-laravel](https://github.com/hitechcloudvn/hitechcloud-hosting-email-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/releases/download/v0.3.0/hitechcloud-hosting-email-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-hosting-email @ git+https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/hosting-email-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/hosting-email-sdk)) |
| Java 17+ | tải `hitechcloud-hosting-email-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-hosting-email:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.HostingEmail.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.HostingEmail` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-hosting-email", git: "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-hosting-email` ([crates.io](https://crates.io/crates/hitechcloud-hosting-email)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-hosting-email-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk.git", from: "0.3.0")`, product `HiTechCloudHostingEmail` |
| Dart 3.3+ / Flutter | `hitechcloud_hosting_email: {git: {url: https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_hosting_email` khi đã lên pub.dev) |

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `v-hosting` | [V-Hosting](https://hitechcloud.vn/v-hosting) | `v---hosting`, `40-nvme-hosting` |
| `hitechmail` | [HiTechMail](https://hitechcloud.vn/hitechmail) | `hitechmail` |
| `vmail` | [vMail](https://hitechcloud.vn/vmail) | `vmail---email-t-n-mi-n-gi--r-` |
| `email-server` | [Email Server](https://hitechcloud.vn/email-server) | `email-server` |
| `google-workspace` | [Google Workspace](https://hitechcloud.vn/google-workspace) | `google-workspace` |
| `ssl-certificates` | [SSL Certificates](https://hitechcloud.vn/ssl-certificates) | `sectigo-ssl`, `digicert-ssl`, `globalsign-ssl-certifcates`, `code-signing-certificate`, `ssl` |

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `sslCertificates` | GET | `/certificate` | Liệt kê chứng chỉ SSL |
| `sslCertificates` | GET | `/certificate/{id}` | Chi tiết chứng chỉ |
| `sslCertificates` | GET | `/certificate/{id}/crt` | Tải chứng chỉ |
| `sslCertificates` | GET | `/certificate/order` | Liệt kê chứng chỉ đang bán |
| `sslCertificates` | POST | `/certificate/order` | Đặt mua chứng chỉ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `sslCertificates` | GET | `/certificate/order/{product_id}/software` | Liệt kê phần mềm máy chủ cho chứng chỉ |
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `hostingServices` | GET | `/service/{id}/reinstall` | Thông tin cài lại |
| `hostingServices` | POST | `/service/{id}/reinstall` | Cài lại máy chủ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hostingServices` | GET | `/service/{id}/status` | Trạng thái nguồn |
| `hostingServices` | POST | `/service/{id}/reset` | Reset máy chủ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hostingServices` | GET | `/service/{id}/bandwidth` | Băng thông máy chủ |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/status` | Trạng thái chứng chỉ |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/dcv-methods` | Các cách xác minh DCV được hỗ trợ |
| `daouSignSsl` | GET | `/service/{id}/daousign_ssl/certificate` | Tải chứng chỉ |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/status` | Trạng thái chứng chỉ |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/dcv-methods` | Các cách xác minh DCV được hỗ trợ |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/certificate` | Tải chứng chỉ |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/auth-info` | Chi tiết xác minh |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/dcv-status` | Trạng thái DCV |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/change-dcv-method` | Đổi cách xác minh DCV |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/resend-approver-email` | Gửi lại email duyệt |
| `webNicSsl` | GET | `/service/{id}/webnic_ssl/csr` | Giải mã CSR |
| `webNicSsl` | POST | `/service/{id}/webnic_ssl/generate-csr` | Tạo CSR |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/status` | Trạng thái chứng chỉ |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/dcv-methods` | Các cách xác minh DCV được hỗ trợ |
| `webNicSslV3` | GET | `/service/{id}/webnic_ssl_v3/certificate` | Tải chứng chỉ |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/status` | Trạng thái chứng chỉ |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/dcv-methods` | Các cách xác minh DCV được hỗ trợ |
| `daouSignSslV2` | GET | `/service/{id}/daousign_ssl_v2/certificate` | Tải chứng chỉ |
| `hiTechCloudPmg` | GET | `/service/{id}/htcpmg/config` | Cấu hình lọc thư |
| `hiTechCloudPmg` | POST | `/service/{id}/htcpmg/domains` | Thêm tên miền |
| `hiTechCloudPmg` | POST | `/service/{id}/htcpmg/transport` | Đặt máy chủ thư đích |
| `hiTechCloudPmg` | GET | `/service/{id}/htcpmg/stats` | Thống kê thư |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
