// swift-tools-version:5.9
// Swift Package for the HiTechCloud Hosting & Email SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudHostingEmail",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudHostingEmail", targets: ["HiTechCloudHostingEmail"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudHostingEmail",
            path: "swift/Sources/HiTechCloudHostingEmail"
        ),
        .testTarget(
            name: "HiTechCloudHostingEmailTests",
            dependencies: ["HiTechCloudHostingEmail"],
            path: "swift/Tests/HiTechCloudHostingEmailTests"
        ),
        .executableTarget(
            name: "HiTechCloudHostingEmailExample",
            dependencies: ["HiTechCloudHostingEmail"],
            path: "swift/Examples/Basic"
        ),
    ]
)
