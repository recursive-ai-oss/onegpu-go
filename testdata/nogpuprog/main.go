// Command nogpuprog is built by the tests to check what the onegpu_nogpu tag
// links: it opens the CPU backend and nothing else.
package main

import (
	"context"
	"fmt"

	"recursiveai.org/go/onegpu"
)

func main() {
	dev, err := onegpu.Open(context.Background())
	if err != nil {
		fmt.Println(err)
		return
	}
	defer dev.Close()
	fmt.Println(dev.Backend())
}
