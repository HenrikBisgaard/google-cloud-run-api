# Use an official lightweight Python image
FROM python:3.11-slim

# Set environment variables to improve Python's performance in a container
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Set the working directory inside the container
WORKDIR /app

# Copy and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application source code into the container
COPY . .

# Command to run the application using Gunicorn
# It listens on the port defined by the PORT environment variable, which Cloud Run sets automatically.
CMD exec gunicorn --bind :$PORT --workers 1 --threads 8 "main:app"

