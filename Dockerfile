# Use official n8n Docker image
FROM n8nio/n8n:latest

# Expose n8n default port
EXPOSE 5678

# n8n will use environment variables for configuration
# See .env.example for required variables
