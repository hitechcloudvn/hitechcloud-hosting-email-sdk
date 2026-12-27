# HiTechCloud Hosting & Email — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-hosting-email:0.2.0` (Java 17+).

```java
HostingEmailClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_TOKEN"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
