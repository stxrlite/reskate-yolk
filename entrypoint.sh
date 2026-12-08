#!/bin/bash
cd /home/container || exit 1

# Make the internal Docker IP available to the startup command
INTERNAL_IP=$(ip route get 1 | awk '{print $(NF-2);exit}')
export INTERNAL_IP

# Print the glibc version so you can confirm it in the console
echo "glibc: $(ldd --version | head -n1)"

# Turn the panel's {{VARIABLE}} syntax into ${VARIABLE} and run it
MODIFIED_STARTUP=$(echo -e "${STARTUP}" | sed -e 's/{{/${/g' -e 's/}}/}/g')
echo -e ":/home/container$ ${MODIFIED_STARTUP}"

eval "${MODIFIED_STARTUP}"
