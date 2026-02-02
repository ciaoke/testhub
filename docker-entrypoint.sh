#!/bin/bash
set -e

# Wait for database to be ready (optional check, usually handled by retry logic or depends_on healthcheck)

# Apply database migrations
# Apply database migrations
echo "Applying database migrations..."
python manage.py migrate

# Collect static files
echo "Collecting static files..."
python manage.py collectstatic --noinput

# Start server
echo "Starting server..."
# Using uvicorn as recommended for async support
exec uvicorn backend.asgi:application --host 0.0.0.0 --port 8000
