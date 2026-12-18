ARG GO_VERSION=latest
FROM golang:${GO_VERSION} AS builder

WORKDIR /build

COPY . .

ARG FRAMEWORK=std
RUN go run github.com/contrast-security-oss/contrast-go-installer@latest latest
RUN CGO_ENABLED=0 contrast-go build -o go-test-bench ./cmd/${FRAMEWORK}

# Move the finished build to a more minimal container
FROM scratch
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=builder /build/views ./views
COPY --from=builder /build/public ./public
COPY --from=builder /build/go-test-bench ./go-test-bench

ENTRYPOINT ["./go-test-bench", "-addr=:8080"]
