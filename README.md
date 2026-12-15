\# CarCam Web Interface (Docker \& Nginx)



A lightweight containerized web application running on \*\*Nginx (`nginx:alpine`)\*\* via Docker and Docker Compose, featuring persistent media storage support.



\## Project Structure



```text

my-docker-site/

├── CarCam.html          # Main web interface

├── Dockerfile           # Docker image configuration (Nginx Alpine)

├── docker-compose.yml   # Container orchestration \& volume mapping

├── .dockerignore        # Files excluded from the build context

├── storage/             # Media files and image data

└── README.md            # Project documentation

```



\## Prerequisites



\* \[Docker Desktop](https://docker.com) installed and running (with WSL 2 enabled on Windows).



\## Quick Start (Recommended)



1\. \*\*Clone the repository:\*\*

&#x20;  ```bash

&#x20;  git clone https://github.com

&#x20;  cd my-docker-site

&#x20;  ```



2\. \*\*Build and start the container:\*\*

&#x20;  ```bash

&#x20;  docker compose up -d --build

&#x20;  ```



3\. \*\*Open in browser:\*\*

&#x20;  Navigate to \[http://localhost:8080](http://localhost:8080)



4\. \*\*Stop and remove the container:\*\*

&#x20;  ```bash

## Continuous Integration

GitHub Actions runs the integration tests on every push and pull request. The
tests validate the Compose configuration, build and start the container, verify
the main page, and confirm that a file from the mounted `storage/` directory is
served.

Run the same tests locally:

```bash
bash tests/test-site.sh
```bash

&#x20;  docker compose down

&#x20;  ```



\## Alternative Run (Docker CLI)



If you prefer running without Docker Compose:



```bash

\# Build the image

docker build -t my-awesome-site .



\# Run the container

docker run -d -p 8080:80 --name carcam-site my-awesome-site



\# Stop the container

docker stop carcam-site

```



\## Storage \& Volumes



The local `./storage` directory is mounted directly to `/usr/share/nginx/html/storage` inside the container. Any `.jpeg` or media files placed in `storage/` are immediately served without rebuilding the image.



