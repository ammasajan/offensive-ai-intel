# Use Node.js 24 LTS on Alpine for a lightweight image
FROM node:24-alpine AS base
WORKDIR /app

# Copy package files and install exact dependencies
COPY package*.json ./
RUN npm ci

# Copy the rest of the application source
COPY . .

# --- Development Stage ---
FROM base AS dev
EXPOSE 4321
# --host 0.0.0.0 ensures Astro/Vite exposes the server outside the container
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

# --- Build & Preview Stage ---
FROM base AS preview
RUN npm run build
EXPOSE 4321
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0"]
