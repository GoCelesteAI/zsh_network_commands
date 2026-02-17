#!/bin/zsh
# curl Basics

# Simple GET request
echo "=== GET request ==="
curl -s https://httpbin.org/get | jq '{origin, url}'
echo "-> curl fetches URL content (GET by default)"

# Save output to file
echo "\n=== Save to file (-o) ==="
curl -s -o /tmp/page.html https://example.com
echo "Saved $(wc -c < /tmp/page.html | tr -d ' ') bytes to /tmp/page.html"
echo "-> -o saves response to a file"

# Follow redirects
echo "\n=== Follow redirects (-L) ==="
curl -s -o /dev/null -w "Status: %{http_code}\n" -L https://httpbin.org/redirect/2
echo "-> -L follows HTTP redirects automatically"

# Headers only
echo "\n=== Headers only (-I) ==="
curl -sI https://example.com | head -4
echo "-> -I shows response headers without body"

# Custom headers
echo "\n=== Custom headers (-H) ==="
curl -s -H "User-Agent: ZshScript/1.0" https://httpbin.org/user-agent | jq '.'
echo "-> -H adds custom request headers"

# Response metadata
echo "\n=== Response info (-w) ==="
curl -s -o /dev/null -w "Status: %{http_code}  Time: %{time_total}s\n" https://example.com
echo "-> -w extracts response metadata"
