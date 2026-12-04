// Command cgolinkprog is built by the tests with cgo enabled: it links the
// standard library's runtime/cgo (through os/user's C lookup) next to onegpu.
package main

import (
	"fmt"
	"os/user"

	"recursiveai.org/go/onegpu"
)

func main() {
	u, err := user.Current()
	fmt.Println(onegpu.Backends(), u != nil, err)
}
