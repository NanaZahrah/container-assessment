FROM golang:1.26-alpine AS builder

WORKDIR /app

COPY go.mod .
COPY main.go .

RUN go build -o app .

FROM alpine:3.19

WORKDIR /app

RUN adduser -D appuser

COPY --from=builder /app/app .

USER appuser

EXPOSE 8080

HEALTHCHECK CMD wget -qO- http://localhost:8080/health || exit 1

CMD ["./app"]