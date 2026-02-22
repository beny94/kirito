FROM golang:1.24.4-alpine AS builder

WORKDIR /app

# We must copy go mod first
COPY go.mod go.sum ./
RUN go mod download

# Oke now copy the source code
COPY . .

# Build it
RUN go build -o kirito main.go

# RUN
FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/kirito .

# Expose port
EXPOSE 8080

# Now run the binary
CMD ["./kirito"]
