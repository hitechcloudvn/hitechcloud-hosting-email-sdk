<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Hosting & Email"></p>

# Showcase: SDK HiTechCloud Hosting & Email

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Hosting, cổng lọc thư và chứng chỉ SSL của HiTechCloud từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-hosting-email-sdk-vi.pptx) · [PDF](hitechcloud-hosting-email-sdk-vi.pdf)

## Ba việc hằng ngày trong một client

| Trước đây | Với dự án này |
| --- | --- |
| Chỉ gia hạn chứng chỉ khi trình duyệt đã cảnh báo | Script liệt kê chứng chỉ và đặt mua bản mới đúng lúc |
| Đổi định tuyến thư phải vào bảng quản lý cổng lọc riêng | Cấu hình lọc, tên miền và máy chủ đích đều là lời gọi API |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Hosting, thư và chứng chỉ

<img src="images/features-vi.png" alt="Đặt mua SSL; CSR và xác minh; Dịch vụ hosting; Cổng lọc thư; 11 client sinh tự động; Sandbox OTE">

## Lấy một chứng chỉ

<img src="images/flow-vi.png" alt="Tạo CSR → Đặt mua → Xác minh → Tải về">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 42 endpoint |
| Nhóm endpoint: 8 | services, sslCertificates, hostingServices, daouSignSsl, webNicSsl, webNicSslV3 và các nhóm khác |
| hitechcloud-hosting-email-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Giới hạn và trách nhiệm

- **Cài lại sẽ xoá hosting.** Cài lại và reset tác động dịch vụ đang chạy: hãy sao lưu trước
- **Chứng chỉ là đơn có phí.** Thử lời gọi đặt mua trên OTE trước khi chạy thật
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-hosting-email-sdk-vi.pdf)
