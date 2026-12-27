// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
using System;
using System.Threading.Tasks;
using HiTechCloud.HostingEmail;

namespace HiTechCloud.HostingEmail.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new HostingEmailClient();
            try
            {
                Console.WriteLine(await client.SslCertificates.CertificateAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
