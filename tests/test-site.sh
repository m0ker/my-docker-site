#!/usr/bin/env bash

set -euo pipefail

readonly BASE_URL="http://127.0.0.1:8080"
readonly INDEX_FILE="$(mktemp)"
readonly STORAGE_FILE="$(mktemp)"

cleanup() {
  docker compose down --volumes --remove-orphans >/dev/null 2>&1 || true
  rm -f "$INDEX_FILE" "$STORAGE_FILE"
}
trap cleanup EXIT

test_compose_config() {
  echo "Testing Docker Compose configuration..."
  docker compose config --quiet
}

test_container() {
  echo "Building and starting the site..."
  docker compose up -d --build

  echo "Testing the main page..."
  for attempt in {1..30}; do
    if curl --fail --silent --show-error --output "$INDEX_FILE" "$BASE_URL/"; then
      break
    fi

    if (( attempt == 30)); then
      echo "The site did not become available within 30 seconds." >&2
      docker compose logs
      exit 1
    fi

    sleep 1
  done

  grep --quiet "<title>Retro Cyber Club 2077</title>" "$INDEX_FILE"

  echo "Testing the mounted storage asset..."
  curl --fail --silent --show-error --output "$STORAGE_FILE" "$BASE_URL/storage/images.jpg"
}

test_compose_config
test_container

echo "All tests passed."
