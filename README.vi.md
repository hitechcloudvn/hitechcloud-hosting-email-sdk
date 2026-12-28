> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Hosting & Email

[![CI](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Quản lý V-Hosting, HiTechMail/vMail/Email Server và chứng chỉ SSL qua User API: nguồn và cài lại hosting, cổng lọc thư, đặt mua và cấp lại chứng chỉ.

Bộ SDK chính thức cho **HiTechCloud Hosting & Email** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 42 endpoint trong 8 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/email-server](https://hitechcloud.vn/email-server), [/google-workspace](https://hitechcloud.vn/google-workspace), [/hitechmail](https://hitechcloud.vn/hitechmail), [/ssl-certificates](https://hitechcloud.vn/ssl-certificates), [/v-hosting](https://hitechcloud.vn/v-hosting), [/vmail](https://hitechcloud.vn/vmail) |
| Package Laravel | [hitechcloudvn/hitechcloud-hosting-email-laravel](https://github.com/hitechcloudvn/hitechcloud-hosting-email-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Khoá API (hbuat_... personal access token or JWT) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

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

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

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
| `sslCertificates` | GET | `/certificate` | List SSL Certificates |
| `sslCertificates` | GET | `/certificate/{id}` | Certificate details |
| `sslCertificates` | GET | `/certificate/{id}/crt` | Download certificate |
| `sslCertificates` | GET | `/certificate/order` | List available certificates |
| `sslCertificates` | POST | `/certificate/order` | Order new certificates **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `sslCertificates` | GET | `/certificate/order/{product_id}/software` | List server software for certificates |
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `hostingServices` | GET | `/service/{id}/reinstall` | Reinstal Details |
| `hostingServices` | POST | `/service/{id}/reinstall` | Reinstall Server **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hostingServices` | GET | `/service/{id}/status` | Server Power status |
| `hostingServices` | POST | `/service/{id}/reset` | Reset Server **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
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

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
