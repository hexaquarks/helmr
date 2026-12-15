[private]
default:
    @just --list

# Run Helmr.
[group('Development')]
run:
    cargo run --locked

# Format Rust sources.
[group('Development')]
fmt:
    cargo fmt --all

# Check the binary and tests.
[group('Quality')]
check:
    cargo check --locked --all-targets

# Lint the binary and tests.
[group('Quality')]
lint:
    cargo clippy --locked --all-targets

# Run the test suite.
[group('Verification')]
test:
    cargo test --locked

# Verify formatting, compilation, lints and tests without rewriting sources.
[group('Verification')]
ci: fmt-check check lint test

[private]
fmt-check:
    cargo fmt --all -- --check
