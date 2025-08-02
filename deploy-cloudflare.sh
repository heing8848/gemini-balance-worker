#!/bin/bash

# Deployment script for Gemini Balance to Cloudflare Workers

echo "Starting deployment of Gemini Balance to Cloudflare Workers..."

# Check if wrangler is installed
if ! command -v wrangler &> /dev/null
then
    echo "Wrangler CLI could not be found. Please install it first:"
    echo "npm install -g wrangler"
    exit 1
fi

# Check if Docker is installed
if ! command -v docker &> /dev/null
then
    echo "Docker could not be found. Please install it first."
    exit 1
fi

# Login to Cloudflare (if not already logged in)
echo "Logging in to Cloudflare..."
wrangler login

# Build the Docker image
echo "Building Docker image..."
docker build -t gemini-balance .

# Deploy to Cloudflare Workers
echo "Deploying to Cloudflare Workers..."
wrangler deploy

echo "Deployment completed!"
echo "Check your Cloudflare dashboard for the deployed URL."