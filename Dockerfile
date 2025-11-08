# Use Nginx image from Docker Hub
FROM nginx:alpine

# Remove default nginx page
RUN rm /usr/share/nginx/html/*

# Copy your HTML page into the container
COPY page.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

