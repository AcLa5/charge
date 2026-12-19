#!/usr/bin/env bash
set -euo pipefail

DART_SASS_VERSION=1.108.2
GO_VERSION=1.25.5
HUGO_VERSION=0.171.2
export TZ=Asia/Shanghai

mkdir -p "${HOME}/.local"

curl -fsSLJO "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz"
tar -C "${HOME}/.local" -xf "dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz"
export PATH="${HOME}/.local/dart-sass:${PATH}"

curl -fsSLJO "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz"
tar -C "${HOME}/.local" -xf "go${GO_VERSION}.linux-amd64.tar.gz"
export PATH="${HOME}/.local/go/bin:${PATH}"

curl -fsSLJO "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz"
mkdir -p "${HOME}/.local/hugo"
tar -C "${HOME}/.local/hugo" -xf "hugo_${HUGO_VERSION}_linux-amd64.tar.gz"
export PATH="${HOME}/.local/hugo:${PATH}"

echo "Dart Sass: $(sass --version)"
echo "Go: $(go version)"
echo "Hugo: $(hugo version)"

git config core.quotepath false
if [ "$(git rev-parse --is-shallow-repository)" = "true" ]; then git fetch --unshallow; fi

if [ -n "${CF_PAGES_URL:-}" ]; then
  hugo --gc --minify --baseURL "${CF_PAGES_URL}/"
else
  hugo --gc --minify
fi
