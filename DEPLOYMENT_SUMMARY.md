# Gemini Balance Cloudflare Deployment Summary

This document summarizes all the steps needed to deploy the Gemini Balance application to Cloudflare Workers.

## Prerequisites

1. [Cloudflare account](https://dash.cloudflare.com/sign-up)
2. [Wrangler CLI](https://developers.cloudflare.com/workers/wrangler/install-and-update/) installed
3. Docker installed on your system
4. Git installed on your system
5. GitHub account

## Step 1: Create a New GitHub Repository

1. Go to [GitHub](https://github.com) and log in to your account
2. Click the "New" button to create a new repository
3. Name your repository (e.g., `gemini-balance-cloudflare`)
4. Make sure to **not** initialize with README, .gitignore, or license
5. Click "Create repository"

## Step 2: Initialize Git Repository and Push Code

1. Open a terminal/command prompt in the project directory
2. Run the git setup script:

   On Unix/Linux/macOS:
   ```bash
   ./git-setup.sh
   ```

   On Windows:
   ```cmd
   git-setup.bat
   ```

3. Follow the instructions in the script to:
   - Create a new branch named `main`
   - Add the GitHub repository as a remote origin
   - Push the code to GitHub

## Step 3: Configure Environment Variables

1. Copy the `.env.example` file to `.env`:
   ```bash
   cp .env.example .env
   ```

2. Edit the `.env` file with your configuration:
   - Set your Gemini API keys in `API_KEYS`
   - Set your access tokens in `ALLOWED_TOKENS`
   - For Cloudflare deployment, SQLite is recommended as the database

## Step 4: Deploy to Cloudflare Workers

1. Login to Cloudflare:
   ```bash
   wrangler login
   ```

2. Deploy the containerized application:
   ```bash
   wrangler deploy
   ```

   Alternatively, you can use the deployment scripts:

   On Unix/Linux/macOS:
   ```bash
   ./deploy-cloudflare.sh
   ```

   On Windows:
   ```cmd
   deploy-cloudflare.bat
   ```

## Step 5: Verify Deployment

1. Check your Cloudflare dashboard for the deployed URL
2. Test the application by accessing the deployed URL
3. Verify that all endpoints are working correctly

## Troubleshooting

If you encounter issues during deployment:

1. Ensure all environment variables are properly set
2. Check that your Cloudflare account has access to Workers with containerized deployment
3. Verify that your Docker installation is working correctly
4. Check the Cloudflare Workers documentation for any specific requirements

## Additional Resources

- [Cloudflare Workers Documentation](https://developers.cloudflare.com/workers/)
- [Wrangler CLI Documentation](https://developers.cloudflare.com/workers/wrangler/)
- [Gemini Balance Documentation](README.md)
- [Cloudflare Deployment Instructions](README_CLOUDFLARE.md)