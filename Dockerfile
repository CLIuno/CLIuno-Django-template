FROM python:3.12-slim

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/

# Set working directory
WORKDIR /app

# Copy dependency files
COPY pyproject.toml uv.lock ./

# Install dependencies
RUN uv sync --frozen --no-dev

# Copy the rest of the application
COPY . .

# Remove .env if it exists and use production env
RUN rm -f .env && cp .env.production .env

# Expose port
EXPOSE 8000

# Create or update the tables, then start the server
CMD ["sh", "-c", "uv run python manage.py migrate --noinput && exec uv run python manage.py runserver 0.0.0.0:8000"]
