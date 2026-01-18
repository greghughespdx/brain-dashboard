FROM nginx:alpine

# Copy the dashboard
COPY index.html /usr/share/nginx/html/
RUN chmod 644 /usr/share/nginx/html/index.html

EXPOSE 80
