"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_hosting_email import ApiError, HostingEmail


def main() -> None:
    client = HostingEmail()
    try:
        print(client.ssl_certificates.certificate())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
