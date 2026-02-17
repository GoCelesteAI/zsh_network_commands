# Zsh Shell Tutorial — Lesson 23: Network Commands

Learn essential network commands in Zsh: curl for HTTP requests and API work, plus diagnostics and file transfer tools.

## Scripts

| Script | Description |
|--------|-------------|
| `setup_demo.sh` | Creates demo files for rsync examples |
| `curl_basics.sh` | GET requests, download, redirects, headers, response info |
| `curl_apis.sh` | POST/PUT/DELETE JSON, jq filtering, auth, query params |
| `network_tools.sh` | ping, nc port check, SSH config, rsync, scp |

## Usage

```zsh
# Create demo data
./setup_demo.sh

# Run any script
./curl_basics.sh
./curl_apis.sh
./network_tools.sh
```

## Topics Covered

- **curl Basics**: GET requests, `-o` save to file, `-L` follow redirects, `-I` headers only, `-H` custom headers, `-s` silent mode, `-w` response metadata
- **APIs with curl**: `-X POST -d` send JSON, `Content-Type` headers, `-X PUT` update, `-X DELETE` remove, `-u` basic auth, query parameters, pipe to `jq`
- **Network Tools**: `ping` connectivity test, `nc -zv` port check, `~/.ssh/config` aliases, `rsync -av` smart sync, `scp` secure copy

## Part of the Zsh Shell Tutorial Series

Taught by CelesteAI
