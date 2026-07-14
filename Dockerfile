# Step 1: Use an official web server image as the foundation
FROM nginx:alpine

# Step 2: Copy our custom website file into the web server's public folder
COPY index.html /usr/share/nginx/html/index.html