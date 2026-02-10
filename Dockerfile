FROM node:22-alpine

WORKDIR /app

# Copy package files
COPY package.json package-lock.json* ./

# Install dependencies
RUN npm install

# Copy the rest of the application
COPY . .

# Build the application
RUN npm run generate

# Expose port
EXPOSE 3000

# Start the application
CMD ["npm", "run", "preview"]
