# Stage 1: Build with Node & Parcel
FROM node:20-alpine AS builder
WORKDIR /app
# Copy package files and install dependencies
COPY package*.json ./
RUN npm ci

# Copy your source and style folders
COPY . .

# Build the static site using Parcel (outputs to /app/dist)
RUN npx parcel build "src/index.html" --dist-dir dist --public-url "/"

# Stage 2: Serve with Nginx
FROM nginx:1.27-alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy built files from the builder stage to Nginx
COPY --from=builder /app/dist /usr/share/nginx/html


