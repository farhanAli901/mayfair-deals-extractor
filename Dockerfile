FROM python:3.11-slim

# Install Chrome and dependencies
# Update apt and install Chromium, Chromedriver, and dependencies
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    gnupg \
    chromium-browser \
    chromium-driver \
    fonts-liberation \
    libnss3 \
    libxss1 \
    libappindicator3-1 \
    libindicator3-7 \
    libgbm1 \
    libgconf-2-4 \
    libasound2 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libxtst6 \
    libxrandr2 \
    libxinerama1 \
    libxkbcommon0 \
    libpango1.0-0 \
    libxcomposite1 \
    libxcursor1 \
    libxi6 \
    libxdamage1 \
    libdbus-1-3 \
    libatspi2.0-0 \
    libgbm1 \
    libxkbcommon-x11-0 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Create symlinks for chromium if needed
RUN ln -sf /usr/bin/chromium-browser /usr/bin/chromium 2>/dev/null || true && \
    ln -sf /usr/bin/chromedriver /usr/bin/chromedriver 2>/dev/null || true

# Set working directory
WORKDIR /app

# Copy requirements
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Expose port
EXPOSE 8000

# Run the application
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]