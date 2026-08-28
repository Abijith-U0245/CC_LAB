# Step 1: Run your first container from Docker Hub
docker container run -it ubuntu top

# Inspect containers
docker container ls

# Enter a running container's namespace
docker container exec -it <container_id> bash
ps -ef
exit

# Step 2: Run multiple containers from Docker Hub

# Run an Nginx server (pulled automatically from Docker Hub)
docker container run --detach --publish 8080:80 --name nginx nginx

# Run a MongoDB server (pulled automatically from Docker Hub)
docker container run --detach --publish 8081:27017 --name mongo mongo:4.4

# Check running containers
docker container ls

# Step 3: Clean up
docker container stop <container_id_1> <container_id_2> <container_id_3>
docker system prune
