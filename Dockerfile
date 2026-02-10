FROM node:22-alpine

WORKDIR /app

# Remove yarn to prevent conflicts
RUN rm -f /usr/local/bin/yarn /usr/local/bin/yarnpkg

# Copy package files
COPY package.json package-lock.json* ./

# Install dependencies with npm only
RUN npm install --legacy-peer-deps

# Copy the rest of the application
COPY . .

# Build the application
RUN npm run generate

# Expose port
EXPOSE 3000

# Start the application
CMD ["npm", "run", "preview"]
