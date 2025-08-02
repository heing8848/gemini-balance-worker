@echo off
REM Deployment script for Gemini Balance to Cloudflare Workers

echo Starting deployment of Gemini Balance to Cloudflare Workers...

REM Check if wrangler is installed
where wrangler >nul 2>&1
if %errorlevel% neq 0 (
    echo Wrangler CLI could not be found. Please install it first:
    echo npm install -g wrangler
    exit /b 1
)

REM Check if Docker is installed
where docker >nul 2>&1
if %errorlevel% neq 0 (
    echo Docker could not be found. Please install it first.
    exit /b 1
)

REM Login to Cloudflare (if not already logged in)
echo Logging in to Cloudflare...
wrangler login

REM Build the Docker image
echo Building Docker image...
docker build -t gemini-balance .

REM Deploy to Cloudflare Workers
echo Deploying to Cloudflare Workers...
wrangler deploy

echo Deployment completed!
echo Check your Cloudflare dashboard for the deployed URL.