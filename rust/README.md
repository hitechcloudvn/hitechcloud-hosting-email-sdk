# hitechcloud-hosting-email (Rust)

Official Rust SDK for HiTechCloud Hosting & Email. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-hosting-email = { git = "https://github.com/hitechcloudvn/hitechcloud-hosting-email-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_hosting_email::{Client, Options};

# async fn run() -> Result<(), hitechcloud_hosting_email::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
