FROM node:20-slim

WORKDIR /app

# Install build tools for native modules
RUN apt-get update && apt-get install -y python3 make g++ && rm -rf /var/lib/apt/lists/*

# Copy package files first
COPY package.json ./
COPY package-lock.json ./

# Install dependencies
RUN npm ci

# Copy source files explicitly
COPY src/ ./src/
COPY api/ ./api/
COPY db/ ./db/
COPY contracts/ ./contracts/
COPY public/ ./public/
COPY index.html ./
COPY vite.config.ts ./
COPY tsconfig.json ./
COPY tsconfig.app.json ./
COPY tsconfig.node.json ./
COPY tsconfig.server.json ./
COPY tailwind.config.js ./
COPY postcss.config.js ./
COPY components.json ./
COPY drizzle.config.ts ./
COPY const.ts ./

# Build the app
RUN npm run build

# Expose port
EXPOSE 3000

# Start
CMD ["npm", "start"]
