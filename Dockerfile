# Use official Python base image
FROM python:3.11-slim

# Set working directory inside the container
WORKDIR /app

# Copy requirements first and install (better Docker layer caching)
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the code
COPY app ./app

# Expose the port Flask will run on
EXPOSE 5000

# Default command to run the app
CMD ["python", "-m", "app.app"]
