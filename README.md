# mtr-docker

A minimal Docker image for running [`mtr`](https://github.com/traviscross/mtr).

## Requirements

- [Docker](https://docs.docker.com/get-docker/)

## Build

```bash
docker build -t mtr-tool .
```

## Usage

### Live interactive mode (default)

Runs continuously, updating in real time:

```bash
docker run --rm -it --network host mtr-tool google.com
```

### Report mode

Runs a fixed number of cycles and prints a summary, useful for scripting:

```bash
docker run --rm --network host mtr-tool --report google.com
```

### Custom cycle count

```bash
docker run --rm --network host mtr-tool --report --report-cycles 20 google.com
```

### TCP instead of ICMP

Useful when ICMP is blocked by a firewall:

```bash
docker run --rm -it --network host mtr-tool --tcp google.com
```

### Numeric output (no DNS resolution)

```bash
docker run --rm -it --network host mtr-tool --no-dns google.com
```

### Combine flags

```bash
docker run --rm -it --network host mtr-tool --tcp --no-dns --report google.com
```

## Flags reference

| Flag | Description |
|---|---|
| `--report` / `-r` | One-shot report mode instead of live view |
| `--report-cycles N` / `-c N` | Number of pings per hop in report mode (default: 10) |
| `--tcp` / `-T` | Use TCP SYN packets instead of ICMP |
| `--udp` / `-u` | Use UDP datagrams instead of ICMP |
| `--no-dns` / `-n` | Do not resolve hostnames |
| `--port P` / `-P` | Target port for TCP/UDP mode |
| `--interval S` / `-i` | Seconds between pings (default: 1) |

Full reference: `man mtr` or [mtr on GitHub](https://github.com/traviscross/mtr).

## Notes

- `--network host` is recommended for accurate results. Without it, traffic is routed through Docker's NAT layer, which can skew hop data.
- `-it` (interactive + TTY) is needed for the live view. It can be omitted in report mode.
- `mtr` may require root privileges to send ICMP packets. If you see permission errors, add `--cap-add=NET_RAW` to the `docker run` command:

```bash
docker run --rm -it --network host --cap-add=NET_RAW mtr-tool google.com
```

## Dockerfile

```dockerfile
FROM alpine:3.22.4

RUN apk add --no-cache mtr

ENTRYPOINT ["mtr"]
```