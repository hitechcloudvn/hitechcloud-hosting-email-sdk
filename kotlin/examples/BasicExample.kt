// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-hosting-email-kotlin:0.2.1.
package vn.hitechcloud.kotlin.hostingemail.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.hostingemail.ApiException
import vn.hitechcloud.kotlin.hostingemail.HostingEmail

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = HostingEmail()
        try {
            val result = client.sslCertificates.certificate()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
