# Use lightweight Nginx image
FROM nginx:alpine

# Copy production application files
COPY dist/ /usr/share/nginx/html/

# Expose application port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
