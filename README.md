# devenv: automatic port allocation ignored

This repo demonstrates a bug where `ports.<name>.allocate` does not pick a free port when the base port is already in use.

## Environment

- Tested with `devenv 2.0.0+3113123` on Linux.

## Repro

1. Terminal A: occupy the base port

```bash
python3 -m http.server 9000
```

2. Terminal B: in this repo, inspect the allocated port

```bash
devenv eval processes | jq '.processes.server.ports.http'
```

Expected output (or similar):

```json
{ "value": 9001, "allocate": 9000 }
```

Actual output:

```json
{ "value": 9000, "allocate": 9000 }
```

This means `config.processes.server.ports.http.value` remains the base port even when it is already in use, defeating the purpose of automatic port allocation.

## Notes

- `devenv info` also shows the process port stuck at `9000` while `9000` is occupied.
