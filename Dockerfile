# Etapa 1: Build
FROM golang:1.24.5-alpine3.22 AS builder

WORKDIR /app
COPY . .
RUN go build -o main .

# Etapa 2: Imagem final
FROM alpine:latest

WORKDIR /root/
COPY --from=builder /app/main .

EXPOSE 8080
CMD ["./main"]
