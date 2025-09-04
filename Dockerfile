# Use official Playwright Docker image with matching version
FROM mcr.microsoft.com/playwright:v1.55.0-noble

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json pnpm-lock.yaml ./

# Install pnpm and dependencies as root
RUN npm install -g pnpm
RUN pnpm install --frozen-lockfile

# Copy project files
COPY . .

# Create vitest attachments directory that will be mounted
RUN mkdir -p /app/.vitest-attachments

# Change ownership to existing pwuser (already exists in Playwright image)
RUN chown -R pwuser:pwuser /app

# Switch to non-root user
USER pwuser

# Expose port for vitest UI (optional)
EXPOSE 51204

# Default command
CMD ["pnpm", "test:run"]