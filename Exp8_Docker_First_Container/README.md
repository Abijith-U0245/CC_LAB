# Ex.No 8 – Creating and Executing Your First Container Using Docker

## Aim
To write a program to create and execute your first container using Docker.

## Procedure

**Step 1: Install Docker on your machine (Ubuntu).**
```bash
$ sudo apt update
$ sudo apt install docker.io
$ sudo docker run hello-world
```
- For macOS / Windows, use the official Docker Desktop installer.

**Step 2: Create your project.**
To create your first Docker application, create a folder on your computer containing two files:
- `main.py` — the python file that will contain the code to be executed.
- `Dockerfile` — the Docker file that will contain the necessary instructions to create the environment.

Folder architecture:
```
├── Dockerfile
└── main.py
```

**Step 3: Edit the Python file.**
Add the following code to `main.py` (see [`code/main.py`](code/main.py)):
```python
#!/usr/bin/env python3
print("Docker is magic!")
```
Nothing exceptional — once you see "Docker is magic!" printed in the terminal, Docker is working.

**Step 4: Edit the Docker file.**
The goal is: our Docker image must contain all the dependencies necessary to launch Python. A Linux (Ubuntu) image with Python installed on it should be enough. The first step is to check Docker Hub (https://hub.docker.com) for a pre-built Python image — search "python" and use the official image.

`Dockerfile` (see [`code/Dockerfile`](code/Dockerfile)):
```dockerfile
# A dockerfile must always start by importing the base image.
# We use the keyword 'FROM' to do that.
# In our example, we want to import the python image.
# So we write 'python' for the image name and 'latest' for the version.
FROM python:latest

# In order to launch our python code, we must import it into our image.
# We use the keyword 'COPY' to do that.
# The first parameter 'main.py' is the name of the file on the host.
# The second parameter '/' is the path where to put the file on the image.
# Here we put the file in the image root folder.
COPY main.py /

# We need to define the command to launch when we run the image.
# We use the keyword 'CMD' to do that.
# The following command will execute "python ./main.py".
CMD [ "python", "./main.py" ]
```

**Step 5: Create the Docker image.**
Once the code is ready and the Dockerfile is written, build the image containing your application:
```bash
$ docker build -t python-test .
```
The `-t` option lets you name your image (here `python-test`), but you can choose any name.

**Step 6: Run the Docker image.**
Once the image is created, launch it:
```bash
$ docker run python-test
```
You should see `Docker is magic!` displayed in your terminal.

## Useful Docker commands
```bash
$ docker image ls                       # List all existing images
$ docker image rm [image name]          # Delete a specific image
$ docker image rm $(docker images -a -q)  # Delete all existing images
$ docker ps -a                          # List all containers (running and not running)
$ docker stop [container name]          # Stop a specific container
$ docker stop $(docker ps -a -q)        # Stop all running containers
$ docker rm [container name]            # Delete a specific container (only if stopped)
$ docker rm $(docker ps -a -q)          # Delete all containers (only if stopped)
$ docker logs [container name]          # Display logs of a container
```

## To Run
The project launch is in two parts: build and start.
```bash
# Build
$ docker build -t [image_name] .

# Launch
$ docker run [image_name]
```

## Code
- [`code/main.py`](code/main.py) — the Python program executed inside the container.
- [`code/Dockerfile`](code/Dockerfile) — instructions to build the container image.

## Output
See [`output.txt`](output.txt):
```
$ docker build -t python-test .
$ docker run python-test
Docker is magic!
```

## Result
Thus the first Docker container was created and executed, and verified successfully.
