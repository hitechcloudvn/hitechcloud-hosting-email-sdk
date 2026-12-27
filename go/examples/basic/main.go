// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	hostingemail "github.com/hitechcloudvn/hitechcloud-hosting-email-sdk/go"
)

func main() {
	client, err := hostingemail.NewClient(hostingemail.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.SslCertificates.Certificate(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
