FROM golang:1.27-alpine@sha256:5f45016684b61f62471a0fb44e9f5db16a4583df2cd2897c8e601123415c124d AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY cmd cmd
COPY internal internal
COPY docker/local/route.go.txt ./cmd/worker/route.go
RUN sed -i '/internal\/platform\/mailer/d;s/mailer.NewSender(/route(/' cmd/worker/main.go
RUN CGO_ENABLED=0 go build -trimpath -o /out/ ./cmd/...
FROM scratch
COPY --from=build /out/ /
COPY --from=build /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=build /usr/local/go/lib/time/zoneinfo.zip /zoneinfo.zip
ENV ZONEINFO=/zoneinfo.zip
USER 10001
