# Ex.No 9 – Run a Container From Docker Hub

## Aim
To write a program to run a container from Docker Hub.

## Procedure

**Step 1:** Check the Docker CLI usage/help:
```bash
$ docker -h
Usage:  docker [OPTIONS] COMMAND

A self-sufficient runtime for containers
...
Management Commands:
  builder     Manage builds
  config      Manage Docker configs
  container   Manage containers
  engine      Manage the docker engine
  image       Manage images
  network     Manage networks
  node        Manage Swarm nodes
  plugin      Manage plugins
  secret      Manage Docker secrets
  service     Manage services
  stack       Manage Docker stacks
  swarm       Manage Swarm
  system      Manage Docker
  trust       Manage trust on Docker images
  volume      Manage volumes
```
The Docker command line is used to manage several features of the Docker Engine; this lab focuses mainly on the **container** command.

Check the installed Docker version:
```bash
$ docker version
Client:
 Version: 19.03.6
Server: Docker Engine - Community
 Engine:
  Version: 19.03.5
```

**Step 2: Run your first container.**
Open a terminal (e.g. on play-with-docker.com or a local Docker install) and run a container using the `ubuntu` image, launching `top`:
```bash
$ docker container run -it ubuntu top
Unable to find image 'ubuntu:latest' locally
latest: Pulling from library/ubuntu
0a2b43a72b60d: Pull complete
18bdd1e546d2: Pull complete
8198342a3e05: Pull complete
f56970a44fd4: Pull complete
Status: Downloaded newer image for ubuntu:latest
```
The `-it` flags allocate a pseudo-TTY needed for `top` to work correctly.

**Step 3: Inspect the container.**
In a new terminal, get the ID of the running container:
```bash
$ docker container ls
CONTAINER ID   IMAGE     COMMAND   CREATED          STATUS          NAMES
b3ad2a23fab3   ubuntu    "top"     29 minutes ago   Up 29 minutes   goofy_nobel
```
Enter the container's namespace with bash:
```bash
$ docker container exec -it b3ad2a23fab3 bash
root@b3ad2a23fab3:/#
```
Inspect the running processes from inside the container:
```bash
root@b3ad2a23fab3:/# ps -ef
UID PID PPID C STIME TTY TIME CMD
root 1 0 0 20:34 ? 00:00:00 top
root 17 0 0 21:06 ? 00:00:00 bash
root 27 17 0 21:14 ? 00:00:00 ps -ef
root@b3ad2a23fab3:/# exit
```

**Step 4: Run multiple containers directly from Docker Hub.**

The Docker Hub is the public central registry for Docker images, containing community and official images.

Run an Nginx server (image pulled automatically from Docker Hub):
```bash
$ docker container run --detach --publish 8080:80 --name nginx nginx
Unable to find image 'nginx:latest' locally
latest: Pulling from library/nginx
36a46ebd5019: Pull complete
57168433389f: Pull complete
332ec8285c50: Pull complete
Status: Downloaded newer image for nginx:latest
```
Access `http://localhost:8080` → shows the "Welcome to nginx!" HTML page.

Run a MongoDB server (image pulled automatically from Docker Hub):
```bash
$ docker container run --detach --publish 8081:27017 --name mongo mongo:4.4
Unable to find image 'mongo:4.4' locally
4.4: Pulling from library/mongo
Status: Downloaded newer image for mongo:4.4
```
Accessing `http://localhost:8081` over HTTP shows a warning from MongoDB (since it is not an HTTP server): *"It looks like you are trying to access MongoDB over HTTP on the native driver port."*

Check running containers:
```bash
$ docker container ls
CONTAINER ID   IMAGE   COMMAND                    CREATED          STATUS          PORTS                     NAMES
d6777df89fea   nginx   "nginx -g 'daemon ...'"    Less than a second ago  Up 2 seconds  0.0.0.0:8080->80/tcp     nginx
ead80a0db505   mongo   "docker-entrypoint..."     17 seconds ago   Up 19 seconds   0.0.0.0:8081->27017/tcp  mongo
af549dccd5cf   ubuntu  "top"                      5 minutes ago    Up 5 minutes                              priceless_kepler
```

**Step 5: Clean up.**
Stop each container in the list:
```bash
$ docker container stop d67 ead af5
```
Remove all stopped containers, unused volumes/networks, and dangling images:
```bash
$ docker system prune
WARNING! This will remove:
  - all stopped containers
  - all volumes not used by at least one container
  - all networks not used by at least one container
  - all dangling images
Are you sure you want to continue? [y/N] y
Deleted Containers: ...
Total reclaimed space: 12B
```

## Code
- [`code/commands.sh`](code/commands.sh) — full set of Docker Hub commands used in this lab.

## Output
Full terminal session saved in [`output.txt`](output.txt).

## Result
Thus the program to run a container from Docker Hub was executed and verified successfully.
