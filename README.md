# ramble_testing
A repo I am using to test out ramble. 

## Build Container:
I am using podman as the container engine but this should all work the same if you swap it for another OCI container engine (e.g Docker).
```bash
podman build -t ramble .
```

## Run Container:
```bash
podman run --rm -it ramble
```

This will start an interactive terminal where ramble readay to use.