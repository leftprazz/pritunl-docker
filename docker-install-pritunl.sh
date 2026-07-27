#!/bin/bash
set -o errexit -o nounset -o pipefail

apt-get update
apt-get install -y curl gnupg

curl -fsSL https://raw.githubusercontent.com/pritunl/pgp/master/pritunl_repo_pub.asc | gpg --dearmor -o /usr/share/keyrings/pritunl.gpg

echo "deb [signed-by=/usr/share/keyrings/pritunl.gpg] https://repo.pritunl.com/stable/apt jammy main" > /etc/apt/sources.list.d/pritunl.list

apt-get update
apt-get install -y pritunl wireguard wireguard-tools

rm -rf /var/lib/apt/lists/*

