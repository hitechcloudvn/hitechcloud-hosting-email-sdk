# HiTechCloud Hosting & Email — .NET SDK

NuGet package: `HiTechCloud.HostingEmail` (.NET 8).

```csharp
using HiTechCloud.HostingEmail;

var client = new HostingEmailClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.HostingEmail.Tests`. See the repository [README](../README.md) for the full guide.
