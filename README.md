# myimage

A small custom Docker image project: an `nginx:alpine` based image that serves a static page, with a healthcheck.

## Files

- `Dockerfile` - image definition (nginx:alpine, copies index.html, healthcheck)
- `index.html` - the static page served by the container

## Build and run

```bash
docker build -t myimage:latest .
docker run -d --name myimage -p 8080:80 myimage:latest
```

Then open http://localhost:8080 in a browser.

## Useful commands

```bash
docker ps                 # check the container is running (healthy)
docker logs myimage       # view nginx logs
docker stop myimage && docker rm myimage
```
