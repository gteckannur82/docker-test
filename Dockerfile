# Use an official Node.js runtime
FROM node:24-alpine

# Create app directory
WORKDIR /backend

# Copy package files first (better layer caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application source
COPY . .

# Expose the application port
EXPOSE 8000

# Start the server
CMD ["npm", "start"]