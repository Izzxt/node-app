# Use the official Node.js LTS image as the base
FROM node:lts-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install --omit=dev

# Copy the rest of the application source code
COPY . .

# Expose the port the app listens on
EXPOSE 3000

# Start the application
CMD ["node", "index.js"]
