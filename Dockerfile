# base image
FROM ubuntu:22.04

# Set working directory
WORKDIR /app

# Install Node.js
RUN apt-get update && \
    apt-get install -y curl ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Copy dependency files first (for caching)
COPY package.json package-lock.json ./

# Install dependencies
RUN npm install

# Copy rest of the app
COPY . .

# Advanced pattern

# # Tells to run these files whenever someone runs the image 
ENTRYPOINT [ "node", "main.js" ]`

