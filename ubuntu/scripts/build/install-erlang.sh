#!/bin/bash -e
################################################################################
##  File:  install-erlang.sh
##  Desc:  Install erlang and rebar3
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/install.sh

# Install prerequisites
apt-get update
apt-get install -y curl gnupg apt-transport-https

# Team RabbitMQ's main signing key
curl -1sLf "https://keys.openpgp.org/vks/v1/by-fingerprint/0A9AF2115F4687BD29803A206B73A36E6026DFCA" | gpg --dearmor | tee /usr/share/keyrings/com.rabbitmq.team.gpg > /dev/null

# Cloudsmith: modern Erlang repository
curl -1sLf https://dl.cloudsmith.io/public/rabbitmq/rabbitmq-erlang/gpg.E495BB49CC4BBE5B.key | gpg --dearmor | tee /usr/share/keyrings/rabbitmq.E495BB49CC4BBE5B.gpg > /dev/null

# Add apt repository
echo "deb [signed-by=/usr/share/keyrings/rabbitmq.E495BB49CC4BBE5B.gpg] https://dl.cloudsmith.io/public/rabbitmq/rabbitmq-erlang/deb/ubuntu $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/rabbitmq.list

# Add preference file (policy)
cat <<EOF > /etc/apt/preferences.d/rabbitmq-erlang
Package: erlang*
Pin: origin dl.cloudsmith.io
Pin-Priority: 1000
EOF

# Update and install
apt-get update
apt-get install -y erlang

# Install rebar3
rebar3_url="https://github.com/erlang/rebar3/releases/latest/download/rebar3"
rebar3_binary_path=$(download_with_retry "$rebar3_url")
install "$rebar3_binary_path" /usr/local/bin/rebar3

invoke_tests "Tools" "erlang"
