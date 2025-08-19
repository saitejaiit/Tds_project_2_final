# Use official Python image
FROM python:3.11

# Set working directory
WORKDIR /app

# Copy all project files
COPY . .

# Install dependencies
RUN pip install --upgrade pip && pip install -r requirements.txt

# Expose the port FastAPI will run on
EXPOSE 8000

# Set environment variables (optional, for production best to use --env-file)
# ENV GROQ_API_KEY=your_key_here

# Run the application
CMD ["python", "app.py"]
