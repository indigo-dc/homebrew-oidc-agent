#!/bin/bash

set -e 

token=$(git config --global github.token)
http https://api.github.com/repos/indigo-dc/oidc-agent/releases/latest "Authorization: Bearer ${token}"
json=$(http https://api.github.com/repos/indigo-dc/oidc-agent/releases/latest "Authorization: Bearer ${token}")
tag=$(echo "${json}" | jq -r '.tag_name')
version=${tag/#v/}

echo "$(dirname "$0")"/updateToRelease.sh "${version}" "$1"
