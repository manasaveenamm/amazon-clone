# Use official Node.js image as the base image
FROM node:18

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json first
# This helps Docker cache dependency installation
COPY package*.json ./

# Install project dependencies
RUN npm install

# Copy the remaining project files
COPY . .

# Expose the React application port
EXPOSE 3000

# Start the React application
CMD ["npm", "start"]
