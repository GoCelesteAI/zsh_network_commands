#!/bin/zsh
# APIs with curl

# POST JSON data
echo "=== POST JSON ==="
curl -s -X POST -H "Content-Type: application/json" -d '{"name":"Alice","role":"admin"}' https://httpbin.org/post | jq '.json'
echo "-> -X POST -d sends data to the server"

# GET and filter with jq
echo "\n=== GET + jq ==="
curl -s https://jsonplaceholder.typicode.com/users/1 | jq '{name, email}'
echo "-> Pipe curl to jq for clean output"

# PUT request
echo "\n=== PUT (update) ==="
curl -s -X PUT -H "Content-Type: application/json" -d '{"status":"updated"}' https://httpbin.org/put | jq '.json'
echo "-> PUT updates an existing resource"

# DELETE request
echo "\n=== DELETE ==="
curl -s -X DELETE https://httpbin.org/delete | jq '{url}'
echo "-> DELETE removes a resource"

# Basic auth
echo "\n=== Authentication (-u) ==="
curl -s -u user:pass https://httpbin.org/basic-auth/user/pass | jq '.'
echo "-> -u sends basic auth credentials"

# Query parameters
echo "\n=== Query parameters ==="
curl -s "https://httpbin.org/get?search=zsh&limit=5" | jq '.args'
echo "-> Add query params directly in the URL"
