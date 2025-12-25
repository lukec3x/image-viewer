# Image Viewer

A web application for viewing and organizing images, built with Ruby on Rails 8.

## Features

- 📁 Organize images into folders
- 🖼️ View images at real size (with height limited to viewport)
- 🌙 Modern dark mode interface
- 🐳 Docker-based development environment
- 📱 Responsive design

## Technologies

- **Ruby on Rails 8.0.4**
- **PostgreSQL 16**
- **Bootstrap 5** (dark theme)
- **Hotwire** (Turbo + Stimulus)
- **Nginx** (image server)
- **Docker & Docker Compose**

## Prerequisites

- Docker and Docker Compose
- Git

## Installation

### 1. Clone the repository

```bash
git clone git@github.com:lukec3x/image-viewer.git
cd image-viewer
```

### 2. Configure environment variables

Create a `.env` file in the project root:

```bash
IMAGE_PATH=/path/to/your/images
NGINX_URL=http://localhost:8080
```

### 3. Start the containers

```bash
docker-compose up -d
```

### 4. Setup the database

```bash
docker-compose exec web rails db:create db:migrate
```

### 5. Access the application

- **Application:** http://localhost:3000
- **Image server (Nginx):** http://localhost:8080

## Development

### Running without Docker

```bash
# Install dependencies
bundle install
yarn install

# Setup the database
rails db:create db:migrate db:seed

# Start the server
bin/dev
```

### Useful commands

```bash
# Container logs
docker-compose logs -f

# Rails console
docker-compose exec web rails console

# Run tests
docker-compose exec web rails test

# Stop containers
docker-compose down
```

## Project Structure

```
├── app/
│   ├── controllers/
│   │   ├── folders_controller.rb
│   │   ├── home_controller.rb
│   │   └── images_controller.rb
│   ├── models/
│   │   ├── folder.rb
│   │   └── image.rb
│   └── views/
│       ├── folders/
│       ├── home/
│       ├── images/
│       └── layouts/
├── config/
├── db/
├── docker-compose.yml
├── Dockerfile
├── Dockerfile.dev
└── nginx/
    └── nginx.conf
```

## Nginx Configuration

Nginx is used to efficiently serve images. Configure the images path through the `IMAGE_PATH` variable in `.env`.

## License

This project is licensed under the MIT License.
