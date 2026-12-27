// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
package vn.hitechcloud.hostingemail;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        HostingEmailClient client = HostingEmailClient.fromEnvironment();
        try {
            System.out.println(client.sslCertificates().certificate());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
