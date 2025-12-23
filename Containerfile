# Build Stage
FROM docker.io/library/rust:1.83-slim-bullseye AS builder

WORKDIR /app

# Copy manifest only to cache dependencies (if we had any)
COPY Cargo.toml .
# Create a dummy main.rs to build dependencies
RUN mkdir src && echo "fn main() {}" > src/main.rs
RUN cargo build --release

# Copy actual source
COPY src src
# Touch main.rs to force rebuild
RUN touch src/main.rs
RUN cargo build --release

# Runtime Stage
FROM docker.io/library/debian:bullseye-slim

WORKDIR /app
COPY --from=builder /app/target/release/eth-node /usr/local/bin/eth-node

CMD ["eth-node"]
