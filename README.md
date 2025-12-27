# Worker Bundle

This bundle runs the Symfony Messenger worker inside Docker. It **must be consumed through** `docker/core`, which adds the bundle to the global `Makefile` surface and wires its compose file into the shared network.

The worker image is built from the PHP bundle image and expects the PHP service to be up and healthy.

## Installation & Daily Flow

```bash
make worker.install  # ensure supervisor config is available
make start           # bring up worker along with other enabled bundles
```

Use `make worker.bash` for an interactive shell. To follow logs use `make worker.logs`.

## Key Targets

Runtime
- `worker.bash` – Get an interactive shell inside the container.
- `worker.logs` – Follow container logs.
- `worker.docker.build` – Build the image from the bundle’s Dockerfile.
- `worker.restart` – Restart the service.

Setup
- `worker.install` – Copy the supervisor program config into `${XO_CONFIG_DIR}/worker`.

## Notes

- The worker depends on the PHP service image and healthcheck. Make sure the PHP bundle is enabled in core.
