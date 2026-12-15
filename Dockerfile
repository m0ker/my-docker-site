FROM nginx:alpine
COPY CarCam.html /usr/share/nginx/html/index.html
COPY storage /usr/share/nginx/html/storage
