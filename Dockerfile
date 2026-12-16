# 1. Use Microsoft's official Playwright image (includes Node.js + Chromium, Firefox, WebKit)
# IMPORTANT: Match the tag version (e.g., v1.50.0) to your @playwright/test version in package.json
FROM mcr.microsoft.com/playwright:v1.63.0-noble

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package files first so Docker caches npm install between builds
COPY package*.json ./
RUN npm ci

# 4. Copy your Playwright tests, page objects, and config into the container
COPY . .

# 5. Run Playwright tests by default when the container starts
CMD ["npx", "playwright", "test"]