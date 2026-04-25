# Multi-stage Dockerfile for the Apteva Tasks app.
# Output: a minimal sidecar image the orchestrator deploys.

FROM golang:1.22-alpine AS build
RUN apk add --no-cache build-base
WORKDIR /src

# Pull go.mod / go.sum first for cache-friendly layer reuse.
COPY go.mod go.sum* ./
# Local replace points at ../app-sdk; copy that too in CI before docker
# build (release.yml does this). For local docker build, run from the
# parent dir: `docker build -f app-tasks/Dockerfile .`
COPY app-sdk/ ../app-sdk/
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -ldflags="-s -w" -o /tasks .

FROM alpine:3.20
RUN apk add --no-cache ca-certificates
COPY --from=build /tasks /usr/local/bin/tasks
COPY migrations/ /migrations/
WORKDIR /data
ENV PORT=8080
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/tasks"]
