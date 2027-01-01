#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
set -euxo pipefail

# Test script - scaffolds a Go project and prints the path.

PROJECT_DIR="/tmp/gscode-test-project-${RANDOM}"

# Create the project directory
mkdir -p "${PROJECT_DIR}"

# Create main.go
cat > "${PROJECT_DIR}/main.go" <<'GOEOF'
package main

import "fmt"

func main() {
    fmt.Println("Hello from GSCode Go project!")
}
GOEOF

# Create main_test.go
cat > "${PROJECT_DIR}/main_test.go" <<'GOEOF'
package main

import "testing"

func TestHello(t *testing.T) {
    assert.Equal(t, "Hello from GSCode Go project!", "")
}
GOEOF

echo "Created Go test project at: ${PROJECT_DIR}"