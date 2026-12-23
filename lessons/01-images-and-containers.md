# 01 · Images and containers

[Setup](../START.md) · [Course map](../README.md) · [Next · Clusters and the control plane](02-clusters-and-the-control-plane.md)

## What it means

An image packages a program and its files. A container is one running instance of that image. A registry distributes images by name, tag or digest.

## Why you need it

A laptop and a build server can run the same packaged server. A tag may move, so pin a reviewed digest when exact reproduction matters.

## Lab

1. The study cards web server listens on 8080. Bind it to 127.0.0.1 so only your machine can reach it.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
docker run --name first-web -d -p 127.0.0.1:18080:8080 nginxinc/nginx-unprivileged:1.28-alpine
docker ps --filter name=first-web
curl -I http://127.0.0.1:18080/
docker logs first-web
docker rm -f first-web
```

## Check your result

Expect HTTP 200 and a HEAD request in the logs. If the port is busy, change only 18080 in both commands. Removing the instance leaves the image cached.

## Think it through

Why can two containers both listen on 8080? Each has its own network namespace. Give them distinct host ports.

---

[Next · Clusters and the control plane](02-clusters-and-the-control-plane.md)
