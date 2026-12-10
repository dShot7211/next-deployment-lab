# Docker image starts from a base image
FROM node:22-alpine

# Creates the /app directory if it does not exist and sets it as the working directory for subsequent instructions.
WORKDIR /app


# Copies package.json and package-lock.json from the build context into /app inside the image
# Local Project -> Image: /app
COPY package*.json ./


# Installs project dependencies inside the image during the build.
RUN npm ci


# Copies the remaining project files into /app, except files excluded by .dockerignore.
COPY . .


# Executes the Next.js production build during Docker image creation.
RUN npm run build


# Sets an environment variable that is available to subsequent build instructions and running containers.
ENV NODE_ENV=production


# Documents that the application is expected to listen on port 3000.
# EXPOSE does not open a firewall port or publish a container port to the host.
# Actual port publishing happens when we run a container:
EXPOSE 3000


# Defines the default command executed when a container starts.
# This command does not execute while building the image.
# It executes when someone runs a container from the image.
CMD ["npm", "run", "start"]