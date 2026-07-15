# 🚀 React Project Docker Setup on EC2

Welcome to this repository! This guide provides everything a new user (or a future version of yourself) needs to know about managing Docker containers and setting up this React project on an AWS EC2 instance.

---

## 🐳 Useful Docker Commands (Cheat Sheet)

Whether you are completely new to Docker or just need a quick refresher, here are the most essential commands to manage your images and containers.

### 📦 Managing Images (The Blueprints)
* **Build an image from a Dockerfile:** ```bash
  docker build -t my-react-app .
(The . tells Docker to look for the Dockerfile in the current directory).

List all downloaded/built images:

Bash
docker images
Delete a specific image:

Bash
docker rmi <image-id-or-name>
🏃‍♂️ Managing Containers (The Running Apps)
Run a container in the background (Detached mode):

Bash
docker run -d -p 80:3000 --name my-running-app my-react-app
(This maps port 80 on your EC2 server to port 3000 inside the React container).

List running containers:

Bash
docker ps
List ALL containers (running and stopped):

Bash
docker ps -a
Stop a running container:

Bash
docker stop <container-name-or-id>
Start a stopped container:

Bash
docker start <container-name-or-id>
Remove/Delete a stopped container:

Bash
docker rm <container-name-or-id>
🛠️ Debugging & Cleanup
View the live logs of a container (great for catching errors):

Bash
docker logs -f <container-name>
Enter a running container's terminal (to check files inside):

Bash
docker exec -it <container-name> /bin/sh
Clean up everything (Removes stopped containers, unused networks, and dangling images):

Bash
docker system prune -a
🌐 How to Set Up This React Project on AWS EC2
Follow these steps to deploy this repository onto a fresh Ubuntu EC2 instance.

Step 1: Connect to your EC2 Instance
SSH into your EC2 server from your local terminal:

Bash
ssh -i "your-key.pem" ubuntu@<your-ec2-public-ip>
Step 2: Install Git and Docker (If not already installed)
Update your server and install the necessary packages:

Bash
sudo apt update -y
sudo apt install git docker.io -y
(Optional: Add your user to the Docker group so you don't have to type sudo before every Docker command):

Bash
sudo usermod -aG docker $USER
newgrp docker
Step 3: Clone the Repository
Download the project files from GitHub to your EC2 server:

Bash
git clone [https://github.com/your-username/your-repo-name.git](https://github.com/your-username/your-repo-name.git)
Step 4: Navigate to the Project Folder
Move into the directory you just cloned:

Bash
cd your-repo-name
Step 5: Build the Docker Image
Tell Docker to read the Dockerfile and build your React application. We will tag (-t) it as react-frontend:

Bash
docker build -t react-frontend .
Step 6: Run the Container
Start the container. React typically runs on port 3000 internally. By mapping it to port 80 on the host (-p 80:3000), users can access the site without typing a port number in the URL.

Bash
docker run -d -p 80:3000 --name my-react-website react-frontend
Step 7: Access Your Live Website!
Open your web browser and paste your EC2 instance's Public IPv4 Address.

Plaintext
http://<your-ec2-public-ip>
(Note: Ensure your EC2 Security Group has an Inbound Rule allowing HTTP (Port 80) traffic from Anywhere (0.0.0.0/0), otherwise the site won't load!)
