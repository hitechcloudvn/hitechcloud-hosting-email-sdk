//! Example: credentials come from `HITECHCLOUD_TOKEN`.
//! Run with `cargo run --example basic`.

use hitechcloud_hosting_email::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.ssl_certificates().certificate().await?;
    println!("{result}");
    Ok(())
}
