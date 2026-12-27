// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: swift run HiTechCloudHostingEmailExample
import Foundation
import HiTechCloudHostingEmail

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try HostingEmail()
            let result = try await client.sslCertificates.certificate()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
