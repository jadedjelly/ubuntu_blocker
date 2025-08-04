#!/bin/bash

# Common Steam TCP port range
STEAM_PORTS="{ 27014-27050 }"

# Check hour
HOUR=$(date +"%H")

if (( HOUR >= 8 && HOUR < 17 )); then
    echo "Blocking Steam and killing processes..."

    # Add blocking rule if not present
    nft list chain inet filter output | grep -q "tcp dport $STEAM_PORTS" || \
    nft add rule inet filter output tcp dport $STEAM_PORTS reject

    # Kill Steam
    pkill -f steam
else
    echo "Unblocking Steam..."

    # Remove rule if present
    nft delete rule inet filter output handle $(nft list chain inet filter output | \
        grep "tcp dport $STEAM_PORTS" | awk '{print $NF}')
fi
