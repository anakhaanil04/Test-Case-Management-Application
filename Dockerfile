# Base image
FROM node:18

# Install PostgreSQL
RUN apt-get update && apt-get install -y postgresql postgresql-contrib && rm -rf /var/lib/apt/lists/*

# Set environment variables for Postgres
ENV POSTGRES_USER=miphi
ENV POSTGRES_PASSWORD=miphi
ENV POSTGRES_DB=testing

# Create app directories
WORKDIR /app

# Copy frontend and backend
COPY frontend /app/frontend
COPY backend /app/backend

# Copy any initial SQL scripts (optional)
# These scripts will run the first time PostgreSQL starts

# Install frontend dependencies
WORKDIR /app/frontend
RUN npm install

# Install backend dependencies
WORKDIR /app/backend
RUN npm install

# Switch back to root app directory
WORKDIR /app

# Expose ports
# 3000 for React frontend
# 5003 for Node backend
# 5432 for PostgreSQL
EXPOSE 3000 5003 5432

# Default command: open bash so you can run npm start manually
CMD service postgresql start && bash
